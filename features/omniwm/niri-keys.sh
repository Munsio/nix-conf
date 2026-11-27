#!/bin/sh
# Rebinds OmniWM hotkeys in a settings.toml to match the niri config (Mod = Option).
set -eu
f=${1:?usage: niri-keys.sh path/to/settings.toml}

map=$(mktemp)
trap 'rm -f "$map"' EXIT
cat >"$map" <<'MAP'
openApp.com.mitchellh.ghostty|Option+Return
closeFocusedWindow|Option+Q
focus.left|Option+Left Arrow
focus.right|Option+Right Arrow
focus.up|Option+Up Arrow
focus.down|Option+Down Arrow
moveColumn.left|Option+Shift+Left Arrow
moveColumn.right|Option+Shift+Right Arrow
move.up|Option+Shift+Up Arrow
move.down|Option+Shift+Down Arrow
move.left|Option+Left Bracket
move.right|Option+Right Bracket
switchWorkspace.0|Option+1
switchWorkspace.1|Option+2
switchWorkspace.2|Option+3
switchWorkspace.3|Option+4
switchWorkspace.4|Option+5
switchWorkspace.5|Option+6
switchWorkspace.6|Option+7
switchWorkspace.7|Option+8
switchWorkspace.8|Option+9
moveColumnToWorkspace.0|Option+Shift+1
moveColumnToWorkspace.1|Option+Shift+2
moveColumnToWorkspace.2|Option+Shift+3
moveColumnToWorkspace.3|Option+Shift+4
moveColumnToWorkspace.4|Option+Shift+5
moveColumnToWorkspace.5|Option+Shift+6
moveColumnToWorkspace.6|Option+Shift+7
moveColumnToWorkspace.7|Option+Shift+8
moveColumnToWorkspace.8|Option+Shift+9
switchWorkspace.previous|Control+Option+Up Arrow
switchWorkspace.next|Control+Option+Down Arrow
moveColumnToWorkspaceUp|Control+Option+Shift+Up Arrow
moveColumnToWorkspaceDown|Control+Option+Shift+Down Arrow
focusMonitorPrevious|Control+Option+Left Arrow
focusMonitorNext|Control+Option+Right Arrow
moveWindowToMonitor.left|Control+Option+Shift+Left Arrow
moveWindowToMonitor.right|Control+Option+Shift+Right Arrow
cycleSizeForward|Option+R
toggleContainerFullPrimarySpan|Option+F
toggleFullscreen|Option+Shift+F
toggleFocusedWindowFloating|Option+V
toggleOverview|Option+O
toggleColumnTabbed|Option+W
MAP

awk -F'|' '
  FNR == NR { want[$1] = $2; chord[$2] = 1; next }
  { line[++n] = $0 }
  END {
    blk = 0
    for (i = 1; i <= n; i++) {
      if (line[i] ~ /^\[/) sect = line[i]
      if (sect == "[launcher]" && line[i] ~ /^terminal = "/) line[i] = "terminal = \"ghostty\""
      if (line[i] == "[[hotkeys]]") { blk++; bline[blk] = 0; bid[blk] = ""; cur = blk; continue }
      if (line[i] ~ /^\[/) cur = 0
      if (!cur) continue
      if (line[i] ~ /^binding = "/) bline[cur] = i
      if (line[i] ~ /^id = "/) { v = line[i]; sub(/^id = "/, "", v); sub(/"$/, "", v); bid[cur] = v }
    }
    for (b = 1; b <= blk; b++) {
      id = bid[b]; seen[id] = 1
      if (!bline[b]) continue
      if (id in want) { line[bline[b]] = "binding = \"" want[id] "\""; continue }
      v = line[bline[b]]; sub(/^binding = "/, "", v); sub(/"$/, "", v)
      if (v in chord) {
        printf "unassigned %s (was %s)\n", id, v > "/dev/stderr"
        line[bline[b]] = "binding = \"Unassigned\""
      }
    }
    for (i = 1; i <= n; i++) print line[i]
    for (id in want) if (!(id in seen)) printf "\n[[hotkeys]]\nbinding = \"%s\"\nid = \"%s\"\n", want[id], id
  }
' "$map" "$f" >"$f.tmp"
cat "$f.tmp" >"$f" && rm "$f.tmp"
