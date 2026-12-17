#!/data/data/com.termux/files/usr/bin/bash
set -e
pkg update -y
pkg install -y python git cloudflared termux-api
pip install --upgrade pip
pip install -r requirements.txt
echo "OK - run ./run.sh"