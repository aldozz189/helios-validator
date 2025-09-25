#!/bin/bash
echo "=== Mulai instalasi Helios Validator ==="
sudo apt update && sudo apt upgrade -y
sudo apt install -y git curl build-essential

if [ ! -d "helios" ]; then
    git clone https://github.com/helioschain/helios.git
fi

cd helios || exit
echo "=== Build node Helios ==="
make build
echo "=== Menjalankan Helios node ==="
./heliosd start &
echo "=== Helios Validator siap! ==="
