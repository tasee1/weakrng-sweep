#!/bin/bash
cd /home/taser/wkrun || exit 1
mkdir -p probe
rm -f probe/*
END=1000000
STEP=$(( (END + 11) / 12 ))
for scheme in $(seq 0 15); do
  echo "scheme=$scheme start=$(date -u +%H:%M:%S)"
  for i in {0..11}; do
    S=$((i * STEP))
    E=$((S + STEP - 1))
    if [ "$i" -eq 11 ]; then E=$END; fi
    ./sweephit "$scheme" "$S" "$E" victims.bin 0 > "probe/s${scheme}_$i.txt" 2> "probe/s${scheme}_$i.err" &
  done
  wait
  n=$(cat probe/s${scheme}_*.txt | wc -l)
  echo "scheme=$scheme hits=$n end=$(date -u +%H:%M:%S)"
done
echo PROBE_DONE
