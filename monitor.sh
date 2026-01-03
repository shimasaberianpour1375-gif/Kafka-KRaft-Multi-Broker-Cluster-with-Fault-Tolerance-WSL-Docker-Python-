#!/bin/bash
set -e

TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
OUT_DIR="monitor_logs/$TIMESTAMP"

mkdir -p "$OUT_DIR"

echo "Saving monitoring snapshot to $OUT_DIR"

echo "===== UPTIME =====" > "$OUT_DIR/system.txt"
uptime >> "$OUT_DIR/system.txt"

echo -e "\n===== MEMORY =====" >> "$OUT_DIR/system.txt"
free -h >> "$OUT_DIR/system.txt"

echo -e "\n===== DISK =====" >> "$OUT_DIR/system.txt"
df -h >> "$OUT_DIR/system.txt"

echo -e "\n===== TOP (first 20 lines) =====" >> "$OUT_DIR/system.txt"
top -b -n1 | head -20 >> "$OUT_DIR/system.txt"

echo "===== DOCKER PS =====" > "$OUT_DIR/docker_ps.txt"
docker ps --format "table {{.Names}}\t{{.Status}}" >> "$OUT_DIR/docker_ps.txt"

echo "===== DOCKER STATS =====" > "$OUT_DIR/docker_stats.txt"
docker stats --no-stream --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}\t{{.MemPerc}}\t{{.NetIO}}\t{{.BlockIO}}" >> "$OUT_DIR/docker_stats.txt"

for BROKER in kafka1 kafka2
do
  echo "===== LOGS for $BROKER =====" > "$OUT_DIR/${BROKER}_logs.txt"
  docker logs --tail 100 "$BROKER" >> "$OUT_DIR/${BROKER}_logs.txt" 2>&1
done

echo "Snapshot completed."
