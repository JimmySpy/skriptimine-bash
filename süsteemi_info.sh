#!/bin/bash

# Lihtne süsteemiinfo skript

echo "=== SÜSTEEMI INFO ==="
echo "Kuupäev ja kellaaeg: $(date)"
echo "Kasutajanimi: $(whoami)"
echo "Hostinimi: $(hostname)"
echo "Töökaust: $(pwd)"
echo ""
echo "=== MÄLU KASUTUS ==="
free -h | head -2
echo ""
echo "=== KETTAKASUTUS ==="
df -h | grep -E "/dev/sd|/dev/nvme|Filesystem"
echo ""
echo "=== PROTSESSOR ==="
lscpu | grep "Model name"
