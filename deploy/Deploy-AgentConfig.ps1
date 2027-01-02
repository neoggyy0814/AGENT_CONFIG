<#
.SYNOPSIS
  部署 AGENT_CONFIG 的 Claude Code 與 Codex 全域指令及自訂技能（可重複執行、可回復）。

.DESCRIPTION
  版本見 $ScriptVersion。Windows PowerShell 5.1 及 PowerShell 7 皆可執行。
  - 部署：Claude/skills/* → Claude 技能目錄；Claude/CLAUDE.md → Claude 設定目錄；
    CODEX/AGENTS.md → Codex 設定目錄；$SharedSkills 所列共用技能在 Codex 技能目錄以目錄連結（Junction）指向 Claude 端同一正本。
  - 退場：legacy-hashes.json 列出的舊技能，只在內容雜湊與已知版本相符時移到備份；其他技能一律不動。
  - 每次有變更就建立唯一備份目錄並寫入 manifest.json；以 -Restore 指定該目錄即可回復。
  - 先完成全部檢查才變更；任何複製、雜湊或連結核對失敗即停止後續相依步驟，並提示回復指令。

.PARAMETER DryRun
  只檢查並列出將執行的變更，不修改任何檔案。

.PARAMETER Restore
  指定某次部署的備份目錄，將當次變更的位置回復為部署前狀態。

.PARAMETER AllowUnknownCore
  現有 CLAUDE.md／AGENTS.md 不是本儲存庫版本時，預設停止；加此參數才覆寫（仍會備份）。

.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy\Deploy-AgentConfig.ps1 -DryRun
.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy\Deploy-AgentConfig.ps1
.EXAMPLE
  powershell -NoProfile -ExecutionPolicy Bypass -File .\deploy\Deploy-AgentConfig.ps1 -Restore "$HOME\agent_config_backups\20261220-153000"
#>
[CmdletBinding()]
param(
  [string]$Source,
  [string]$ClaudeDir = $(if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }),
  [string]$CodexHome = $(if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }),
  [string]$CodexSkillsDir = (Join-Path (Join-Path $HOME '.agents') 'skills'),
  [string]$BackupRoot = (Join-Path $HOME 'agent_config_backups'),
  [switch]$DryRun,
  [string]$Restore,
  [switch]$AllowUnknownCore
)

$ErrorActionPreference = 'Stop'
# Windows PowerShell 5.1 的 param 預設值取不到腳本路徑，改在本體計算
$ScriptDir = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
if (-not $Source) { $Source = Split-Path -Parent $ScriptDir }
$ScriptVersion = 'v1.4'
$SharedSkills = @('custom-formal-delivery', 'custom-voice-dubbing', 'custom-retention-cleanup')   # Claude 與 Codex 共用、由 Codex 目錄連結指向 Claude 正本

# ---------- 共用函式 ----------
function Say([string]$m)  { Write-Host $m }
function Ok([string]$m)   { Write-Host "  [OK] $m" -ForegroundColor Green }
function Warn([string]$m) { Write-Host "  [注意] $m" -ForegroundColor Yellow }
function Fail([string]$m) { throw "停止：$m" }

function Norm([string]$p) {
  if (-not $p) { return '' }
  $p = $p -replace '^\\\\\?\\', '' -replace '^\\\?\?\\', ''
  return [IO.Path]::GetFullPath($p).TrimEnd('\', '/').ToLowerInvariant()
}

# 回傳 missing / file / dir / link（目錄或檔案的重新剖析點，不跟隨）
function Get-State([string]$p) {
  try { $a = [IO.File]::GetAttributes($p) } catch { return 'missing' }
  if ($a -band [IO.FileAttributes]::ReparsePoint) { return 'link' }
  if ($a -band [IO.FileAttributes]::Directory) { return 'dir' }
  return 'file'
}

function Get-LinkTarget([string]$p) {
  $t = @((Get-Item -LiteralPath $p -Force).Target)
  if ($t.Count -eq 0 -or -not $t[0]) { return '' }
  return [string]$t[0]
}

# 列出目錄樹，不進入連結；回傳 Rel、Full、IsDir、IsLink
function Get-Tree([string]$root) {
  $list = New-Object System.Collections.Generic.List[object]
  $stack = New-Object System.Collections.Generic.Stack[string]
  $stack.Push($root)
  while ($stack.Count -gt 0) {
    $d = $stack.Pop()
    foreach ($e in [IO.Directory]::GetFileSystemEntries($d)) {
      $a = [IO.File]::GetAttributes($e)
      $isDir = [bool]($a -band [IO.FileAttributes]::Directory)
      $isLink = [bool]($a -band [IO.FileAttributes]::ReparsePoint)
      $list.Add([pscustomobject]@{ Rel = $e.Substring($root.Length).TrimStart('\', '/'); Full = $e; IsDir = $isDir; IsLink = $isLink })
      if ($isDir -and -not $isLink) { $stack.Push($e) }
    }
  }
  return $list.ToArray()
}

function Get-ByteHash([string]$p) { return (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToLowerInvariant() }

# 文字正規化雜湊：去 BOM、CRLF→LF，供辨識歷史版本
function Get-NormHash([string]$p) {
  $t = [IO.File]::ReadAllText($p, [Text.Encoding]::UTF8) -replace "`r`n", "`n"
  $b = (New-Object Text.UTF8Encoding $false).GetBytes($t)
  $sha = [Security.Cryptography.SHA256]::Create()
  try { return (($sha.ComputeHash($b) | ForEach-Object { $_.ToString('x2') }) -join '') } finally { $sha.Dispose() }
}

# 兩個目錄檔案集合與位元組雜湊完全相同（且目的端無連結）
function Test-SameTree([string]$src, [string]$dst) {
  if ((Get-State $dst) -ne 'dir') { return $false }
  $s = @(Get-Tree $src | Where-Object { -not $_.IsDir })
  $d = @(Get-Tree $dst)
  if (@($d | Where-Object { $_.IsLink }).Count -gt 0) { return $false }
  $d = @($d | Where-Object { -not $_.IsDir })
  if ($s.Count -ne $d.Count) { return $false }
  foreach ($f in $s) {
    $t = Join-Path $dst $f.Rel
    if ((Get-State $t) -ne 'file') { return $false }
    if ((Get-ByteHash $f.Full) -ne (Get-ByteHash $t)) { return $false }
  }
  return $true
}

function Read-Frontmatter([string]$skillMd) {
  $txt = [IO.File]::ReadAllText($skillMd, [Text.Encoding]::UTF8)
  $m = [regex]::Match($txt, '\A---\r?\n(.*?)\r?\n---', 'Singleline')
  if (-not $m.Success) { return $null }
  $fm = $m.Groups[1].Value
  $n = [regex]::Match($fm, '(?m)^name:\s*(.+?)\s*$')
  $d = [regex]::Match($fm, '(?m)^description:\s*(.+?)\s*$')
  return [pscustomobject]@{ Name = $(if ($n.Success) { $n.Groups[1].Value.Trim([char[]]@(34, 39)) } else { '' }); HasDescription = $d.Success }
}

# ---------- 備份與 manifest ----------
$script:BackupDir = $null
$script:Entries = New-Object System.Collections.Generic.List[object]

function Start-Backup {
  if ($script:BackupDir) { return }
  $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
  $dir = Join-Path $BackupRoot $stamp
  $i = 1
  while (Test-Path -LiteralPath $dir) { $dir = Join-Path $BackupRoot "$stamp-$i"; $i++ }
  New-Item -ItemType Directory -Path (Join-Path $dir 'items') -Force | Out-Null
  $script:BackupDir = $dir
  Save-Manifest
}

function Save-Manifest {
  $obj = [pscustomobject]@{
    scriptVersion = $ScriptVersion; created = (Get-Date).ToString('s'); source = $Source
    claudeDir = $ClaudeDir; codexHome = $CodexHome; codexSkillsDir = $CodexSkillsDir
    entries = $script:Entries.ToArray()
  }
  $json = $obj | ConvertTo-Json -Depth 5
  [IO.File]::WriteAllText((Join-Path $script:BackupDir 'manifest.json'), $json, (New-Object Text.UTF8Encoding $false))
}

# 變更前登記原狀態；回傳備份項目的完整路徑（無需備份時為 $null）
function Register-Change([string]$path, [string]$action) {
  Start-Backup
  $state = Get-State $path
  $rel = $null; $target = $null
  if ($state -eq 'link') { $target = Get-LinkTarget $path }
  elseif ($state -ne 'missing') { $rel = 'items\' + ('{0:D2}' -f ($script:Entries.Count + 1)) + '-' + (Split-Path -Leaf $path) }
  $script:Entries.Add([pscustomobject]@{ path = $path; action = $action; prior = $state; backup = $rel; linkTarget = $target })
  Save-Manifest
  if ($rel) { return (Join-Path $script:BackupDir $rel) }
  return $null
}

function Remove-PathSafely([string]$p) {
  switch (Get-State $p) {
    'missing' { return }
    'link' { if ([IO.Directory]::Exists($p) -or ([IO.File]::GetAttributes($p) -band [IO.FileAttributes]::Directory)) { [IO.Directory]::Delete($p) } else { [IO.File]::Delete($p) } }
    'file' { Remove-Item -LiteralPath $p -Force }
    'dir' {
      if (@(Get-Tree $p | Where-Object { $_.IsLink }).Count -gt 0) { Fail "$p 內含連結，不自動刪除" }
      Remove-Item -LiteralPath $p -Recurse -Force
    }
  }
}

# ---------- 回復模式 ----------
if ($Restore) {
  $mf = Join-Path $Restore 'manifest.json'
  if (-not (Test-Path -LiteralPath $mf)) { Fail "找不到 $mf" }
  $m = Get-Content -LiteralPath $mf -Raw -Encoding UTF8 | ConvertFrom-Json
  $entries = @($m.entries)
  [array]::Reverse($entries)
  Say "回復 $Restore（共 $($entries.Count) 項，依相反順序）"
  $unsure = 0
  foreach ($e in $entries) {
    if ($e.backup) {
      $b = Join-Path $Restore $e.backup
      if ((Get-State $b) -eq 'missing') { $unsure++; Warn "$($e.path) 沒有備份，無法確認是否已變更，保留現狀"; continue }
    }
    Remove-PathSafely $e.path
    switch ($e.prior) {
      'missing' { }
      'link'    {
        & cmd /c mklink /J "$($e.path)" "$($e.linkTarget)" | Out-Null
        if ($LASTEXITCODE -ne 0) { Fail "無法重建連結 $($e.path) → $($e.linkTarget)" }
      }
      'file'    { Copy-Item -LiteralPath (Join-Path $Restore $e.backup) -Destination $e.path -Force }
      'dir'     { Copy-Item -LiteralPath (Join-Path $Restore $e.backup) -Destination $e.path -Recurse -Force }
    }
    Ok "$($e.path) → 部署前狀態（$($e.prior)）"
  }
  if ($unsure) { Warn "回復不完整：$unsure 項沒有備份，請自行確認上列位置。備份目錄保留未刪。"; exit 2 }
  Say "回復完成。備份目錄保留未刪。請重開 Claude Code 與 Codex。"
  return
}

# ---------- 第 0 階段：檢查（不變更） ----------
Say "AGENT_CONFIG 部署腳本 $ScriptVersion$(if ($DryRun) { '（僅檢查）' })"
$Source = (Resolve-Path -LiteralPath $Source).Path
$ClaudeSkills = Join-Path $ClaudeDir 'skills'
Say "  來源：$Source"
Say "  Claude 設定目錄：$ClaudeDir$(if ($env:CLAUDE_CONFIG_DIR) { '（CLAUDE_CONFIG_DIR）' })"
Say "  Codex 設定目錄：$CodexHome$(if ($env:CODEX_HOME) { '（CODEX_HOME）' })"
Say "  Codex 技能目錄：$CodexSkillsDir"
Say "  備份根目錄：$BackupRoot"

$srcSkillsRoot = Join-Path $Source 'Claude\skills'
$srcClaudeMd = Join-Path $Source 'Claude\CLAUDE.md'
$srcAgentsMd = Join-Path $Source 'CODEX\AGENTS.md'
$legacyFile = Join-Path $ScriptDir 'legacy-hashes.json'
foreach ($p in @($srcSkillsRoot, $srcClaudeMd, $srcAgentsMd, $legacyFile)) {
  if ((Get-State $p) -eq 'missing') { Fail "來源缺少 $p" }
}
$legacy = Get-Content -LiteralPath $legacyFile -Raw -Encoding UTF8 | ConvertFrom-Json

$srcSkills = @(Get-ChildItem -LiteralPath $srcSkillsRoot -Directory | Sort-Object Name)
if ($srcSkills.Count -eq 0) { Fail '來源沒有任何技能' }
foreach ($s in $srcSkills) {
  $md = Join-Path $s.FullName 'SKILL.md'
  if ((Get-State $md) -ne 'file') { Fail "來源技能缺 SKILL.md：$($s.Name)" }
  $fm = Read-Frontmatter $md
  if (-not $fm -or $fm.Name -ne $s.Name -or -not $fm.HasDescription) { Fail "來源技能 frontmatter 不符（name 須等於資料夾名且有 description）：$($s.Name)" }
  if (@(Get-Tree $s.FullName | Where-Object { $_.IsLink }).Count -gt 0) { Fail "來源技能含連結：$($s.Name)" }
}
foreach ($sh in $SharedSkills) { if (-not ($srcSkills | Where-Object { $_.Name -eq $sh })) { Fail "來源缺共用技能 $sh" } }
Ok "來源檔案齊全（技能 $($srcSkills.Count) 個）"

if ((Get-State $ClaudeDir) -ne 'dir') { Fail "Claude 設定目錄不存在：$ClaudeDir（未安裝 Claude Code 或路徑不同，可用 -ClaudeDir 指定）" }
if ((Get-State $CodexHome) -ne 'dir') { Fail "Codex 設定目錄不存在：$CodexHome（未安裝 Codex 或路徑不同，可用 -CodexHome 指定）" }
foreach ($p in @($ClaudeSkills, $CodexSkillsDir)) {
  $st = Get-State $p
  if ($st -ne 'dir' -and $st -ne 'missing') { Fail "$p 不是一般目錄（$st），不處理" }
}
if ((Norm $CodexSkillsDir) -eq (Norm (Join-Path $CodexHome 'skills'))) { Fail '-CodexSkillsDir 不可指定為 CODEX_HOME\skills（該位置只供退場舊副本）' }
$root = [IO.Path]::GetPathRoot((Norm $BackupRoot))
foreach ($p in @($ClaudeDir, $CodexHome, $CodexSkillsDir)) {
  if ([IO.Path]::GetPathRoot((Norm $p)) -ne $root) { Fail "$p 與備份根目錄不在同一磁碟，請以 -BackupRoot 指定同一磁碟的位置" }
}

# 已知核心版本：儲存庫歷史＋本腳本上次部署的內容
$stateFile = Join-Path $BackupRoot 'deployed-state.json'
$known = @{ 'CLAUDE.md' = @($legacy.knownCore.'CLAUDE.md'); 'AGENTS.md' = @($legacy.knownCore.'AGENTS.md') }
if ((Get-State $stateFile) -eq 'file') {
  $prev = Get-Content -LiteralPath $stateFile -Raw -Encoding UTF8 | ConvertFrom-Json
  foreach ($k in @('CLAUDE.md', 'AGENTS.md')) { if ($prev.$k) { $known[$k] += $prev.$k } }
}

$plan = New-Object System.Collections.Generic.List[object]

# 技能
foreach ($s in $srcSkills) {
  $dst = Join-Path $ClaudeSkills $s.Name
  $st = Get-State $dst
  if ($st -eq 'link' -or $st -eq 'file') { Fail "$dst 是$st，不是一般目錄，不覆寫" }
  if ($st -eq 'dir' -and @(Get-Tree $dst | Where-Object { $_.IsLink }).Count -gt 0) { Fail "$dst 內含連結，不覆寫" }
  if (Test-SameTree $s.FullName $dst) { Ok "Claude 技能已是最新：$($s.Name)" }
  else { $plan.Add([pscustomobject]@{ Kind = 'skill'; Src = $s.FullName; Dst = $dst; Name = $s.Name }) }
}

# 核心檔
foreach ($c in @(@{ Src = $srcClaudeMd; Dst = (Join-Path $ClaudeDir 'CLAUDE.md'); Key = 'CLAUDE.md' }, @{ Src = $srcAgentsMd; Dst = (Join-Path $CodexHome 'AGENTS.md'); Key = 'AGENTS.md' })) {
  $st = Get-State $c.Dst
  if ($st -eq 'dir' -or $st -eq 'link') { Fail "$($c.Dst) 不是一般檔案（$st）" }
  if ($st -eq 'file' -and (Get-ByteHash $c.Dst) -eq (Get-ByteHash $c.Src)) { Ok "$($c.Key) 已是最新"; continue }
  if ($st -eq 'file' -and ($known[$c.Key] -notcontains (Get-NormHash $c.Dst))) {
    if ($AllowUnknownCore) { Warn "$($c.Dst) 不是本儲存庫版本，依 -AllowUnknownCore 備份後覆寫" }
    else { Fail "$($c.Dst) 不是本儲存庫已知版本（可能有本機修改）。先比對；確定覆寫請加 -AllowUnknownCore（仍會備份）" }
  }
  $plan.Add([pscustomobject]@{ Kind = 'core'; Src = $c.Src; Dst = $c.Dst; Name = $c.Key })
}

# Codex 共用技能連結
$linkPaths = @()
foreach ($SharedSkill in $SharedSkills) {
$linkPath = Join-Path $CodexSkillsDir $SharedSkill
$linkTarget = Join-Path $ClaudeSkills $SharedSkill
$linkPaths += $linkPath
switch (Get-State $linkPath) {
  'missing' { $plan.Add([pscustomobject]@{ Kind = 'link'; Dst = $linkPath; Src = $linkTarget; Name = $SharedSkill }) }
  'link' {
    $t = Get-LinkTarget $linkPath
    if ((Norm $t) -eq (Norm $linkTarget)) { Ok "Codex 連結目標正確：$t" }
    else { Fail "$linkPath 已是連結但指向 $t，不是預期的 $linkTarget；請自行確認後處理" }
  }
  'dir' {
    if ($SharedSkill -ne 'custom-formal-delivery') { Fail "$linkPath 是一般目錄，不是本腳本建立的連結；請自行比對後處理" }
    # 9.2 的舊 Codex 入口：只有 SKILL.md（已知版本）及 references\formal-delivery.md
    $items = @(Get-Tree $linkPath)
    $md = Join-Path $linkPath 'SKILL.md'
    $okEntry = ((Get-State $md) -eq 'file') -and (@($legacy.legacyCodexEntry) -contains (Get-NormHash $md))
    foreach ($i in $items) {
      if ($i.Rel -eq 'SKILL.md' -or ($i.Rel -eq 'references' -and $i.IsDir -and -not $i.IsLink)) { continue }
      if ($i.Rel -eq 'references\formal-delivery.md' -and -not $i.IsDir) {
        if (@($legacy.legacyClaudeSkills.'formal-delivery') -contains (Get-NormHash $i.Full)) { continue }
      }
      $okEntry = $false
    }
    if (-not $okEntry) { Fail "$linkPath 是一般目錄且無法確認為本儲存庫的舊入口，不處理" }
    $plan.Add([pscustomobject]@{ Kind = 'retire'; Dst = $linkPath; Name = "Codex 舊入口 $SharedSkill" })
    $plan.Add([pscustomobject]@{ Kind = 'link'; Dst = $linkPath; Src = $linkTarget; Name = $SharedSkill })
  }
  default { Fail "$linkPath 是檔案，不處理" }
}
}

# 舊技能退場（只處理確認屬於本儲存庫者）
$skipped = New-Object System.Collections.Generic.List[string]
foreach ($prop in $legacy.legacyClaudeSkills.PSObject.Properties) {
  $name = $prop.Name; $hashes = @($prop.Value)
  $p = Join-Path $ClaudeSkills $name
  $st = Get-State $p
  if ($st -eq 'missing') { continue }
  $items = @(); if ($st -eq 'dir') { $items = @(Get-Tree $p) }
  $md = Join-Path $p 'SKILL.md'
  if ($st -eq 'dir' -and $items.Count -eq 1 -and $items[0].Rel -eq 'SKILL.md' -and -not $items[0].IsLink -and ($hashes -contains (Get-NormHash $md))) {
    $plan.Add([pscustomobject]@{ Kind = 'retire'; Dst = $p; Name = "Claude 舊技能 $name" })
  } else { $skipped.Add("Claude 技能 $name（內容不是本儲存庫已知版本或含其他檔案，保留不動）") }
}
foreach ($oldCodex in @((Join-Path $CodexSkillsDir 'formal-delivery'), (Join-Path (Join-Path $CodexHome 'skills') 'formal-delivery'))) {
switch (Get-State $oldCodex) {
  'missing' { }
  'link' {
    $t = Get-LinkTarget $oldCodex
    if ((Norm $t) -eq (Norm (Join-Path $ClaudeSkills 'formal-delivery'))) { $plan.Add([pscustomobject]@{ Kind = 'retire'; Dst = $oldCodex; Name = 'Codex 舊連結 formal-delivery' }) }
    else { $skipped.Add("$oldCodex（連結指向 $t，非本儲存庫部署，保留不動）") }
  }
  'dir' {
    $items = @(Get-Tree $oldCodex)
    $md = Join-Path $oldCodex 'SKILL.md'
    if ($items.Count -eq 1 -and $items[0].Rel -eq 'SKILL.md' -and -not $items[0].IsLink -and (@($legacy.legacyClaudeSkills.'formal-delivery') -contains (Get-NormHash $md))) {
      $plan.Add([pscustomobject]@{ Kind = 'retire'; Dst = $oldCodex; Name = 'Codex 舊技能 formal-delivery' })
    } else { $skipped.Add("$oldCodex（內容無法確認，保留不動）") }
  }
  default { $skipped.Add("$oldCodex（非目錄，保留不動）") }
}
}

# 共用技能的舊無前綴副本（Claude 與 Codex 技能目錄）：內容與已知版本完全相同才退場
if ($legacy.legacySharedSkills) {
  foreach ($prop in $legacy.legacySharedSkills.PSObject.Properties) {
    $name = $prop.Name; $hashes = @($prop.Value)
    foreach ($root in @($ClaudeSkills, $CodexSkillsDir, (Join-Path $CodexHome 'skills'))) {
      $p = Join-Path $root $name
      $st = Get-State $p
      if ($st -eq 'missing') { continue }
      $items = @(); if ($st -eq 'dir') { $items = @(Get-Tree $p) }
      $md = Join-Path $p 'SKILL.md'
      if ($st -eq 'dir' -and $items.Count -eq 1 -and $items[0].Rel -eq 'SKILL.md' -and -not $items[0].IsLink -and ($hashes -contains (Get-NormHash $md))) {
        $plan.Add([pscustomobject]@{ Kind = 'retire'; Dst = $p; Name = "已由共用技能取代的 $name（$root）" })
      } else { $skipped.Add("$p（已由共用技能取代，但內容與已知版本不同或含其他檔案，保留不動；請自行比對，避免重複觸發）") }
    }
  }
}

# CODEX_HOME\skills 中與共用技能同名的舊副本（Codex 可能同時讀取此位置而載入舊規則）
$codexOld = Join-Path $CodexHome 'skills'
if ($legacy.sharedSkillHistory -and (Get-State $codexOld) -eq 'dir') {
  foreach ($sh in $SharedSkills) {
    $p = Join-Path $codexOld $sh
    $st = Get-State $p
    if ($st -eq 'missing') { continue }
    if ($st -eq 'link') {
      $t = Get-LinkTarget $p
      if ((Norm $t) -eq (Norm (Join-Path $ClaudeSkills $sh))) { $plan.Add([pscustomobject]@{ Kind = 'retire'; Dst = $p; Name = "Codex 舊位置的重複連結 $sh" }) }
      else { $skipped.Add("$p（與共用技能同名的連結，指向 $t；Codex 可能讀到舊規則，請自行確認後移除）") }
      continue
    }
    $hashes = @($legacy.sharedSkillHistory.$sh)
    $ok = ($st -eq 'dir') -and ((Get-State (Join-Path $p 'SKILL.md')) -eq 'file')
    if ($ok) {
      foreach ($i in @(Get-Tree $p)) {
        if ($i.Rel -eq 'references' -and $i.IsDir -and -not $i.IsLink) { continue }
        if ($i.IsDir) { $ok = $false; break }
        if ($i.Rel -eq 'SKILL.md') { if ($i.IsLink -or ($hashes -notcontains (Get-NormHash $i.Full))) { $ok = $false; break }; continue }
        if ($i.Rel -like 'references\*.md') { if ($hashes -contains (Get-NormHash $i.Full)) { continue } }
        $ok = $false; break
      }
    }
    if ($ok) { $plan.Add([pscustomobject]@{ Kind = 'retire'; Dst = $p; Name = "Codex 舊位置的共用技能副本 $sh" }) }
    else { $skipped.Add("$p（與共用技能同名，Codex 可能讀到舊規則；內容無法確認為本儲存庫版本，保留不動，請自行比對後移除）") }
  }
}

# 依相依順序：技能 → Codex 連結 → 核心 → 退場
$order = @{ skill = 1; retireEntry = 2; link = 3; core = 4; retire = 5 }
$idx = 0
$ordered = @($plan | ForEach-Object {
    $k = $_.Kind; if ($k -eq 'retire' -and ($linkPaths -contains $_.Dst)) { $k = 'retireEntry' }
    $idx++
    [pscustomobject]@{ O = $order[$k]; I = $idx; Item = $_ } } | Sort-Object O, I | ForEach-Object { $_.Item })

Say ''
if ($ordered.Count -eq 0) { Say '無須變更。' }
else {
  Say "將執行 $($ordered.Count) 項變更："
  foreach ($x in $ordered) { Say "  - [$($x.Kind)] $($x.Name) → $($x.Dst)" }
}
foreach ($s in $skipped) { Warn "略過：$s" }

# ---------- 第 1–4 階段：變更 ----------
$changed = $false
if (-not $DryRun -and $ordered.Count -gt 0) {
  try {
    foreach ($x in $ordered) {
      switch ($x.Kind) {
        'skill' {
          $stage = Join-Path $ClaudeDir (".agent-config-staging-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
          & robocopy $x.Src $stage /E /COPY:DAT /R:1 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
          $rc = $LASTEXITCODE
          if ($rc -ge 8) { Remove-PathSafely $stage; Fail "robocopy 複製 $($x.Name) 失敗（回傳碼 $rc）" }
          if (-not (Test-SameTree $x.Src $stage)) { Remove-PathSafely $stage; Fail "暫存複本雜湊不符：$($x.Name)" }
          $bk = Register-Change $x.Dst 'replace-dir'
          if ($bk) { Move-Item -LiteralPath $x.Dst -Destination $bk }
          Move-Item -LiteralPath $stage -Destination $x.Dst
          if (-not (Test-SameTree $x.Src $x.Dst)) { Fail "部署後雜湊不符：$($x.Name)" }
          Ok "已部署 Claude 技能 $($x.Name)"
        }
        'core' {
          $tmp = $x.Dst + '.agent-config-new'
          Copy-Item -LiteralPath $x.Src -Destination $tmp -Force
          if ((Get-ByteHash $tmp) -ne (Get-ByteHash $x.Src)) { Remove-Item -LiteralPath $tmp -Force; Fail "暫存複本雜湊不符：$($x.Name)" }
          $bk = Register-Change $x.Dst 'replace-file'
          if ($bk) { Move-Item -LiteralPath $x.Dst -Destination $bk }
          Move-Item -LiteralPath $tmp -Destination $x.Dst
          if ((Get-ByteHash $x.Dst) -ne (Get-ByteHash $x.Src)) { Fail "部署後雜湊不符：$($x.Name)" }
          Ok "已部署 $($x.Dst)"
        }
        'link' {
          if ((Get-State $x.Src) -ne 'dir') { Fail "連結目標不存在：$($x.Src)" }
          if ((Get-State $CodexSkillsDir) -eq 'missing') { New-Item -ItemType Directory -Path $CodexSkillsDir | Out-Null }
          [void](Register-Change $x.Dst 'create-link')
          New-Item -ItemType Junction -Path $x.Dst -Target $x.Src | Out-Null
          $t = Get-LinkTarget $x.Dst
          if ((Norm $t) -ne (Norm $x.Src)) { Fail "連結建立後目標不符：$t" }
          Ok "已建立 Codex 連結 $($x.Dst) → $t"
        }
        'retire' {
          $bk = Register-Change $x.Dst 'retire'
          if ($bk) { Move-Item -LiteralPath $x.Dst -Destination $bk } else { Remove-PathSafely $x.Dst }
          Ok "已退場（保留於備份）：$($x.Name)"
        }
      }
      $changed = $true
    }
  } catch {
    Write-Host ''
    Write-Host "部署中斷：$($_.Exception.Message)" -ForegroundColor Red
    if ($script:BackupDir) {
      Write-Host "已完成的變更記錄在 $script:BackupDir。回復指令：" -ForegroundColor Red
      Write-Host "  powershell -NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -Restore `"$script:BackupDir`""
    }
    exit 1
  }
  # 記錄本次部署的核心內容，供下次辨識
  $st = @{ 'CLAUDE.md' = @(Get-NormHash (Join-Path $ClaudeDir 'CLAUDE.md')); 'AGENTS.md' = @(Get-NormHash (Join-Path $CodexHome 'AGENTS.md')) }
  [IO.File]::WriteAllText($stateFile, ($st | ConvertTo-Json), (New-Object Text.UTF8Encoding $false))
}

if ($DryRun) { Say ''; Say '僅檢查，未變更任何檔案。'; return }

# ---------- 第 5 階段：驗證 ----------
Say ''
Say '【一、檔案部署】'
$deployOk = $true
foreach ($s in $srcSkills) { if (-not (Test-SameTree $s.FullName (Join-Path $ClaudeSkills $s.Name))) { $deployOk = $false; Warn "雜湊不符：$($s.Name)" } }
if ((Get-ByteHash (Join-Path $ClaudeDir 'CLAUDE.md')) -ne (Get-ByteHash $srcClaudeMd)) { $deployOk = $false; Warn 'CLAUDE.md 雜湊不符' }
if ((Get-ByteHash (Join-Path $CodexHome 'AGENTS.md')) -ne (Get-ByteHash $srcAgentsMd)) { $deployOk = $false; Warn 'AGENTS.md 雜湊不符' }
foreach ($sh in $SharedSkills) {
  $lp = Join-Path $CodexSkillsDir $sh; $lt = Join-Path $ClaudeSkills $sh
  if ((Get-State $lp) -ne 'link' -or (Norm (Get-LinkTarget $lp)) -ne (Norm $lt)) { $deployOk = $false; Warn "Codex 連結不符：$sh" }
}
if ($deployOk) { Ok '全部檔案與來源雜湊一致，Codex 連結目標正確' }

Say '【二、技能辨識條件（靜態）】'
$discOk = $true
$roots = @($ClaudeSkills, $CodexSkillsDir, (Join-Path $CodexHome 'skills'))
foreach ($r in $roots) {
  if ((Get-State $r) -ne 'dir') { continue }
  $names = @{}
  foreach ($d in @(Get-ChildItem -LiteralPath $r -Directory -Force)) {
    $md = Join-Path $d.FullName 'SKILL.md'
    if ((Get-State $md) -ne 'file') { continue }
    $fm = Read-Frontmatter $md
    if (-not $fm) { continue }
    if ($names.ContainsKey($fm.Name)) { $discOk = $false; Warn "$r 內技能名稱重複：$($fm.Name)（$($names[$fm.Name]) 與 $($d.Name)）" }
    else { $names[$fm.Name] = $d.Name }
  }
}
# Codex 兩個技能目錄合併檢查同名技能
$codexNames = @{}
foreach ($r in @($CodexSkillsDir, (Join-Path $CodexHome 'skills'))) {
  if ((Get-State $r) -ne 'dir') { continue }
  foreach ($d in @(Get-ChildItem -LiteralPath $r -Directory -Force)) {
    $md = Join-Path $d.FullName 'SKILL.md'
    if ((Get-State $md) -ne 'file') { continue }
    $fm = Read-Frontmatter $md
    if (-not $fm -or -not $fm.Name) { continue }
    if ($codexNames.ContainsKey($fm.Name) -and $codexNames[$fm.Name] -ne $r) { $discOk = $false; Warn "Codex 兩個技能目錄都有 $($fm.Name)（$($codexNames[$fm.Name]) 與 $r），可能讀到舊規則" }
    else { $codexNames[$fm.Name] = $r }
  }
}
foreach ($sh in $SharedSkills) {
  $viaLink = Join-Path (Join-Path $CodexSkillsDir $sh) 'SKILL.md'
  $fm = $null; if ((Get-State $viaLink) -eq 'file') { $fm = Read-Frontmatter $viaLink }
  if (-not $fm -or $fm.Name -ne $sh) { $discOk = $false; Warn "經 Codex 連結讀不到正確的 $sh" }
}
if ($discOk) { Ok '技能名稱無重複，Codex 可經連結讀取共用技能（不代表平台已實際辨識）' }

Say '【三、實際載入（需手動確認）】'
Say "  1. 重開 Claude Code：/skills 應有 $($srcSkills.Count) 個 custom- 技能、無舊名稱；/memory 應載入 $ClaudeDir\CLAUDE.md"
Say "  2. 重開 Codex：技能清單應有 $($SharedSkills -join '、')，且無 formal-delivery、voice-dubbing、local-tts-voxcpm2 等舊名"
Say '  3. 典型交付任務中確認技能確實被調用；純問答不應載入正文'

if ($script:BackupDir) {
  Say ''
  Say "備份與回復資料：$script:BackupDir"
  Say "回復：powershell -NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -Restore `"$script:BackupDir`""
}
if (-not ($deployOk -and $discOk)) { exit 2 }
