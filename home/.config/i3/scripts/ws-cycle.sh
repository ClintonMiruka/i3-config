#!/bin/bash

# get all existing workspaces (dynamic)
ws=($(i3-msg -t get_workspaces | jq -r '.[].name' | sort -n))

# current workspace
current=$(i3-msg -t get_workspaces | jq -r '.[] | select(.focused==true).name')

# find index of current workspace
for i in "${!ws[@]}"; do
    if [[ "${ws[$i]}" == "$current" ]]; then
        idx=$i
        break
    fi
done

# next index (loop around)
next=$(( (idx + 1) % ${#ws[@]} ))

# switch
i3-msg workspace "${ws[$next]}"
