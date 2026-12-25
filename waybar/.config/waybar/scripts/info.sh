#!/usr/bin/env bash

WEATHER=$(curl -fsS --max-time 15 "https://wttr.in/?format=%c+%Z:+%t+%P+%u+%h+%w+%p" 2>/dev/null)

echo $WEATHER
