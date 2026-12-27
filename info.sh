#!/bin/bash
echo "===== Infos systeme ====="
echo "PC: $(hostname)"
echo
echo "--- RAM ---"
awk '/MemTotal/ {printf "Totale: %.1f Go\n", $2/1048576}
     /MemFree/  {printf "Libre: %.1f Go\n", $2/1048576}' /proc/meminfo
echo
echo "--- Disque ---"
df -h /c
echo
echo "--- Adresse IP ---"
ipconfig | grep "IPv4"
