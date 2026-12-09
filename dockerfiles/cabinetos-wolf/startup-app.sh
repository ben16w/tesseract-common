#!/bin/bash
# Runs the CabinetOS frontend inside gamescope, which Wolf's base app provides.
# CABINETOS_ROMM is set by the Wolf app entry, not here.
set -e

source /opt/gow/bash-lib/utils.sh
source /opt/gow/launch-comp.sh

export CABINETOS_STORAGE="${CABINETOS_STORAGE:-$HOME/cabinetos}"
mkdir -p "$CABINETOS_STORAGE"

gow_log "CabinetOS storage root: $CABINETOS_STORAGE"

# "Power off" needs the system bus, which a container lacks, so the frontend
# stays running. Stop it when it is chosen so the container exits.
watch_power_off() {
  while IFS= read -r line; do
    printf '%s\n' "$line"
    [[ $line == "[power] power off chosen"* ]] && pkill -f '^/usr/bin/cabinetos-frontend'
  done
}

launcher /usr/bin/cabinetos-frontend > >(watch_power_off) 2>&1
