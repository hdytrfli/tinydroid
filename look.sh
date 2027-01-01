. tools/dev/env.sh; B=$PWD/target/quick/tinydroid; mkdir -p look; T=$(mktemp -d); mkdir -p $T/d/data
export DISPLAY=:94; Xvfb $DISPLAY -screen 0 1600x1000x24 > /dev/null 2>&1 & sleep 1; openbox > /dev/null 2>&1 & sleep 1
m() { echo "$1: $(awk '/^(Rss|Private_Clean|Private_Dirty):/ { printf "%s %d  ", $1, $2 }' /proc/$P/smaps_rollup)"; }
dots() { xdotool mousemove --window $W $((WIDTH - 32)) $((HEIGHT - 20)) click 1; sleep ${1:-1}; }
start() { $B --sys $SYS --data $T/d --locale en-US --no-stats --offline > look/$1.log 2>&1 & P=$!; sleep 30; W=$(xdotool search --class tinydroid | tail -1); eval "$(xdotool getwindowgeometry --shell $W | grep -E '^(WIDTH|HEIGHT)=')"; xdotool mousemove --window $W 200 300; sleep 5; }
{
start panel; m "before"; dots 3; m "open"; dots 20; m "closed 20 s"; sleep 40; m "closed 60 s"
for n in 10 20 40; do for i in $(seq 10); do dots; dots; done; [ $n = 40 ] && for i in $(seq 10); do dots; dots; done; sleep 20; m "opened $n times more, 20 s"; done; sleep 40; m "and 60 s"; kill $P; wait $P
start icon; m "without the panel: before"; xdotool mousemove --window $W 72 480 click 1; sleep 3; m "the files opened by their icon"; xdotool mousemove --window $W 32 $((HEIGHT - 20)) click 1; sleep 20; m "closed 20 s"; sleep 40; m "closed 60 s"; kill $P; wait $P
} 2>&1 | tee look/rates.txt
