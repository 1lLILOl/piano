#!/bin/bash

luaRef="bin/lua"

mainNm="server/main.lua"

cd "$(dirname "$0")"


LOCK="/tmp/piano_launcher.lock"

# se já existe lock, não inicia
if [ -f "$LOCK" ] && kill -0 "$(cat "$LOCK")" 2>/dev/null; then
    exit 0
fi

# salva PID atual
echo $$ > "$LOCK"

# remove lock ao sair
trap "rm -f $LOCK" EXIT

lua $mainNm
