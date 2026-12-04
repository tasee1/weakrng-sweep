#!/bin/bash
cd /home/taser/wkrun || exit 1
mkdir -p out
rm -f out/*
STEP=357913941
for i in {0..11}; do
  S=$((i * STEP))
  E=$((S + STEP - 1))
  if [ "$i" -eq 11 ]; then E=4294967295; fi
  nohup ./sweephit 14 "$S" "$E" victims.bin 0 > "out/sh14_$i.txt" 2> "out/sh14_$i.err" &
  echo $! > "out/pid_$i"
done
sleep 2
pgrep -c sweephit
pgrep -af sweephit | head -3
