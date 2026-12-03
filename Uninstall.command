#!/bin/bash
# Uninstall the beatbox looper ("Loop Station.app").
# Double-click this file (the first time: Control-click > Open). It asks before doing anything,
# moves things to the Trash (so you can still get them back) and never touches anything else.
# DRY_RUN=1 ./Uninstall.command only shows what it would remove.

ID="local.loopstation"
APPS=("/Applications/Loop Station.app" "$HOME/Applications/Loop Station.app" "$HOME/Downloads/Loop Station.app" "$HOME/Desktop/Loop Station.app")
DATA="$HOME/Library/Application Support/LoopStation"
EXTRA=("$HOME/Library/Preferences/$ID.plist" "$HOME/Library/Saved Application State/$ID.savedState" "$HOME/Library/Caches/$ID" "$HOME/Library/HTTPStorages/$ID")

say() { printf '%s\n' "$*"; }
trash() {
  local p="$1"; [ -e "$p" ] || return 0
  if [ -n "$DRY_RUN" ]; then say "  would move to Trash: $p"; return 0; fi
  if osascript -e 'on run a' -e 'tell application "Finder" to delete (POSIX file (item 1 of a) as alias)' -e 'end run' "$p" >/dev/null 2>&1; then say "  moved to Trash: $p"
  elif rm -rf "$p"; then say "  deleted: $p"
  else say "  couldn't remove: $p"; fi
}

say "Beatbox looper uninstaller"
say ""
found=()
for a in "${APPS[@]}"; do [ -d "$a" ] && found+=("$a"); done
if [ ${#found[@]} -eq 0 ]; then say "The app isn't in Applications, Downloads or Desktop. (If it's somewhere else, drag it to the Trash yourself.)"; else say "App found:"; for a in "${found[@]}"; do say "  $a"; done; fi
[ -d "$DATA" ] && say "Your loops, memories and settings: $DATA"
say ""
say "  1) Remove the app AND your loops, memories and settings"
say "  2) Remove the app only (keep your loops and memories in case you reinstall)"
say "  3) Cancel"
read -r -p "Choose 1, 2 or 3: " c
case "$c" in 1|2) ;; *) say "Cancelled. Nothing was changed."; exit 0;; esac

# quit the app first so it can't write its settings back afterwards
if pgrep -f "Loop Station.app/Contents/MacOS/LoopApp" >/dev/null; then
  say "Quitting the app..."; [ -z "$DRY_RUN" ] && osascript -e "tell application id \"$ID\" to quit" >/dev/null 2>&1
  for i in 1 2 3 4 5 6 7 8 9 10; do pgrep -f "Loop Station.app/Contents/MacOS/LoopApp" >/dev/null || break; sleep 1; done
  if [ -z "$DRY_RUN" ] && pgrep -f "Loop Station.app/Contents/MacOS/LoopApp" >/dev/null; then say "The app is still open. Quit it, then run this again."; exit 1; fi
fi

for a in "${found[@]}"; do trash "$a"; done
for p in "${EXTRA[@]}"; do trash "$p"; done
if [ "$c" = 1 ]; then trash "$DATA"; [ -z "$DRY_RUN" ] && tccutil reset Microphone "$ID" >/dev/null 2>&1 && say "  microphone permission reset"
else [ -d "$DATA" ] && say "  kept: $DATA"; fi
say ""; say "Done. You can close this window."
