#!/usr/bin/env bash
# Команды запуска на каждой backend-ВМ при свободном порте 8080.
mkdir -p "$HOME/hw4-web"
printf 'Hello from %s\n' "$(hostname)" > "$HOME/hw4-web/index.html"
nohup python3 -m http.server 8080 --bind 0.0.0.0 --directory "$HOME/hw4-web" > "$HOME/hw4-web.log" 2>&1 < /dev/null &
