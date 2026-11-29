---
name: checkpoint
description: Checkpoint the session into the Obsidian vault and log which Playbook plays were used.
disable-model-invocation: true
---

# Checkpoint

Use this session's vault (the session-start note names it) and its `_rules/capture.md`.

1. **State**: append what changed to the project's `changelog.md`, decisions with their reasons to `decisions.md`, and open work as to-dos. Separate confirmed facts from assumptions.
2. **Handoff**: if Nick will continue in a fresh session, add a short `## Handoff` section to the project page: goal, done, open questions, exact next step. Under 300 words. Replace the previous handoff.
3. **Plays**: in the Personal vault, check which plays in `Areas/AI/Playbook/` this session used. For each: `uses` +1, `last_used` today, and one `evidence` line if it changed the outcome. Name any technique that worked and isn't a play as a candidate for Nick. Add no new plays.
4. **Commit** per `capture.md` and push.

End with one line: `Captured: <what, where>`.
