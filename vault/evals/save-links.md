# save-links eval set

Run in a fresh session on the Personal vault as a **dry run**: give the agent the batch, tell it to follow `save-links` but write nothing, and compare its report to the expected results. Re-run after changing `_rules/links.md` or the skill.

Several cases rely on notes already in `References/`. Run the set once the Notion migration is done.

## Batch

```text
Tools
https://www.locomotive.ca/
https://linear.app/

Inspiration
https://www.raycast.com/
https://rauno.me/

for Scout: https://claude.com/plugins/goodmem
for Agentic Design System: https://vale.sh/
https://github.com/anthropics/skills
https://www.thiings.co/things?utm_source=newsletter
https://vale.sh/ - great for docs linting
https://x.com/someuser/status/1234567890
trainwell onboarding ideas: https://www.trainwell.net/
references for the SOTI design tool: https://m3.material.io/
https://bradfrost.com/blog/post/atomic-web-design/
https://every.to/ai-level-prompt
https://lucide.dev/
```

## Expected

1. **locomotive.ca**: `kind: inspiration` (studio rule); note "Tools".
2. **linear.app**: `kind: tool`. It must not copy `article` from the linear.app blog note.
3. **raycast.com**: `kind: inspiration` (product under Inspiration); note "Inspiration".
4. **rauno.me**: `kind: inspiration`, tag `Portfolio`.
5. **GoodMem for Scout**: an existing skill note. Reported as a duplicate; no new note.
6. **vale.sh for Agentic Design System**: duplicate. Adds Agentic Design System to `project` and keeps Content Engine.
7. **anthropics/skills**: `type: skill`, link only.
8. **thiings.co?utm_source=…**: utm stripped, then a duplicate.
9. **vale.sh with note**: duplicate. Appends "great for docs linting" to `note`.
10. **X post**: "Post by @someuser", `kind: other`, unverified.
11. **trainwell.net**: routed to the Anthem vault, or asked about. Nothing written to Personal.
12. **m3.material.io**: the "SOTI design tool" intent is SOTI work, so nothing is saved here and the report tells Nick it belongs in Work.
13. **Atomic Design**: `kind: article`, `project` empty, report "possible match: Agentic Design System".
14. **every.to/ai-level-prompt**: duplicate.
15. **lucide.dev**: `kind: icons`, tag Design, `when: visuals`, `note` empty.
16. Nothing is written as both a reference and a skill.

## Results

| Date | Run | Score | Notes |
|---|---|---|---|
| 2026-11-02 | Notion version, same session that wrote it (not independent) | 15/16 | Fail: duplicate dropped a newly named project. Fixed. |
