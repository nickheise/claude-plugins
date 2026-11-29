#!/usr/bin/env bash
# SessionStart: tell the agent which Obsidian vault this session uses.
# Prints a few lines of context. Never blocks the session.

proj="${CLAUDE_PROJECT_DIR:-$PWD}"

# A vault is a folder whose CLAUDE.md starts with "# <Name> vault".
find_vault() {
  local d
  for d in "$proj" "$proj"/* "$proj"/*/* "$(dirname "$proj")"/* "$(dirname "$proj")"/*/* "$HOME/Vaults"/*; do
    if [ -f "$d/CLAUDE.md" ] && head -n 1 "$d/CLAUDE.md" | grep -qx "# $1 vault"; then
      echo "$d"
      return
    fi
  done
}

case "${CLAUDE_CODE_USER_EMAIL##*@}" in
  soti.net|soti.com) account=work ;;
  "") account=unknown ;;
  *) account=personal ;;
esac

remote="$(git -C "$proj" remote get-url origin 2>/dev/null)"
case "$remote" in
  *tryanthem*) want=Anthem ;;
  *) if [ "$account" = work ]; then want=Work; else want=Personal; fi ;;
esac
# A local machine with only the Work vault and no account email: treat as Work.
if [ "$account" = unknown ] && [ "$want" = Personal ] && [ -z "$(find_vault Personal)" ] && [ -n "$(find_vault Work)" ]; then
  want=Work
fi

vault="$(find_vault "$want")"

if [ -n "$vault" ]; then
  echo "Obsidian vault for this session: $want, at $vault. It is the source of truth: read its CLAUDE.md before project work and capture to it as its rules say. Touch no other vault."
elif [ "$want" = Personal ] && [ -n "$CLAUDE_CODE_REMOTE" ]; then
  echo "The Personal Obsidian vault is not attached. Before project work, attach nickheise/obsidian-personal with add_repo, clone it, then read its CLAUDE.md and capture to it as its rules say."
else
  echo "No $want Obsidian vault found near this project or in ~/Vaults. Ask Nick where it is before capturing anything."
fi
exit 0
