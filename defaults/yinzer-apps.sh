#!/bin/bash

# Offer Yinzer Tech's apps as Omarchy web apps, plus the vini CLI.
# Each is opt-in; nothing here runs without a yes.

set -euo pipefail

# name|url — the icon is each app's PWA icon.
APPS=(
  "Yinz AI|https://ai.yinzer.tech"
  "Yinz Sports Management|https://sm.yinzer.tech"
  "Yinz Sports Video|https://sv.yinzer.tech"
  "Yinz Music|https://music.yinzer.tech"
  "Yinz Video|https://video.yinzer.tech"
  "Yinz Notes|https://notes.yinzer.tech"
  "Nebby|https://nebby.yinzer.tech"
  "Yinz Seat|https://seat.yinzer.tech"
  "Yinz Store|https://store.yinzer.tech"
  "Yinz Market|https://market.yinzer.tech"
  "Yinz Town|https://town.yinzer.tech"
  "Yinz Park|https://park.yinzer.tech"
  "Pulse|https://pulse.yinzer.tech"
  "Kudos|https://kudos.yinzer.tech"
  "Standup Picker|https://sp.yinzer.tech"
)

choices=()
for app in "${APPS[@]}"; do
  choices+=("${app%%|*}")
done

mapfile -t picked < <(gum choose --no-limit --header "Add Yinzer Tech web apps" --selected "$(IFS=,; echo "${choices[*]}")" "${choices[@]}" || true)

for name in "${picked[@]}"; do
  for app in "${APPS[@]}"; do
    if [[ ${app%%|*} == "$name" ]]; then
      url=${app#*|}
      # One unreachable app must not stop the rest.
      omarchy-webapp-install "$name" "$url" "$url/icon.512.png" || echo "Skipped $name: could not reach $url"
    fi
  done
done

if command -v bun >/dev/null; then
  if gum confirm "Install the vini CLI?"; then
    bun add -g @yinzer-tech/vini
  fi
else
  echo "Skipping vini: it needs Bun (https://bun.sh)."
fi
