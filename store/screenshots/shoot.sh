#!/bin/bash
# shoot.sh OUT.png FONTSIZE WAIT jqp-args...  - jqp in a real xterm under Xvfb, 1440x1080 (run in devbox)
# Env BIN=<unsquashfs'd snap>/bin; cwd = /home/user/demo (files from store/demo).
# Needs Xvfb, xterm, xdotool, ImageMagick, Ubuntu Mono. Env KEYS="..." = xdotool keys sent before the shot.
here=$(cd "$(dirname "$0")" && pwd)
out=$1 fs=$2 wait=$3; shift 3
# soft 16-color palette (jqp's default theme uses the terminal's ANSI colors)
PAL=(); i=0; for c in '#16212c' '#f7768e' '#9ece6a' '#e0af68' '#7aa2f7' '#bb9af7' '#7dcfff' '#c0caf5' \
  '#41536a' '#ff8fa3' '#b9f27c' '#ffc777' '#9ab8ff' '#c9a9ff' '#a4e1ff' '#e6eef4'; do PAL+=(-xrm "XTerm*color$i: $c"); i=$((i+1)); done
D=:92
Xvfb $D -screen 0 1440x1080x24 >/dev/null 2>&1 & XV=$!; sleep 1.5
DISPLAY=$D LC_ALL=C.UTF-8 TERM=xterm-256color COLORTERM=truecolor xterm -geometry 80x24+0+0 -fa 'Ubuntu Mono' -fs "$fs" \
  -bg '#0e1a24' -fg '#e6eef4' "${PAL[@]}" -bc -b 0 +sb -T jqp -e bash -c 'sleep 1; exec "$BIN/jqp" "$@"' jqp "$@" & XT=$!
sleep 0.6; DISPLAY=$D xdotool search --sync --class xterm windowsize 1440 1080
sleep "$wait"
[ -n "$KEYS" ] && { DISPLAY=$D xdotool key --delay 150 $KEYS; sleep 1.5; }
DISPLAY=$D import -window root "$out"; kill $XT $XV 2>/dev/null; wait 2>/dev/null
