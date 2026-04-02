#!/bin/bash
# Custom bash commands and aliases

# Unique history with filtering command
huniq() {
    history | awk '
    {
        line = $0
        cmd = $0
        sub(/^[[:space:]]*[0-9]+[[:space:]]+/, "", cmd)

        key = tolower(cmd)
        seen[key] = line
    }
    END {
        for (k in seen)
            print seen[k]
    }' | sort -n | grep -i -- "$*"
}

# Display most popular commands with history event numbers
topcmd() {
    local limit=${1:-30}
    history | awk '
    {
        cmd = $0
        sub(/^[[:space:]]*[0-9]+[[:space:]]+/, "", cmd)
        if (!(cmd in seen)) {
            seen[cmd] = 1
            count[cmd]++
            first_event[cmd] = $1
        } else {
            count[cmd]++
        }
    }
    END {
        for (cmd in count)
            print count[cmd] " " first_event[cmd] " " cmd
    }' | sort -rn | head -n "$limit" | sort -n | awk '{event=$2; $1=""; $2=""; printf "%-5s  %s\n", event, substr($0,3)}'
}
