---
name: custom-alignment-summary
description: 整理對齊事項：產出可貼入新對話的精簡摘要（結論、決策、待辦、修改脈絡及關鍵事實）。僅在使用者明確呼叫時執行。
disable-model-invocation: true
argument-hint: "[含歷史]"
---

# 整理對齊事項

Version: v1.0 | Revised: 2026-12-16 | Basis: 個人版自訂指令 v2.0「整理對齊事項」

Produce a concise summary the user can paste into a new conversation or session. Do not write to auto memory, `CLAUDE.md` or project records, and do not run `/compact` or shorten the current conversation.

- Default scope: this session. If the argument is 「含歷史」 ($ARGUMENTS), also read related past material that is actually accessible (e.g. the project's handoff record, `PROJECT_CONTEXT.md`, relevant Git history); group by topic and do not assume history is complete.
- Cover key conclusions and decisions, completed and pending items, revision context, and key facts (numbers, names, versions, paths, commits).
- Separate confirmed from unconfirmed items; use the latest confirmed version; do not speculate.
- Write in Taiwanese Traditional Chinese, as plain text ready to paste.
