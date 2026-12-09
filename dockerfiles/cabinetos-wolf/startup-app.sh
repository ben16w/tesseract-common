#!/bin/bash
# Runs the CabinetOS frontend inside gamescope, which Wolf's base app provides.
# CABINETOS_ROMM is set by the Wolf app entry, not here.
set -e

source /opt/gow/bash-lib/utils.sh
source /opt/gow/launch-comp.sh

export CABINETOS_STORAGE="${CABINETOS_STORAGE:-$HOME/cabinetos}"
mkdir -p "$CABINETOS_STORAGE"

gow_log "CabinetOS storage root: $CABINETOS_STORAGE"
launcher /usr/bin/cabinetos-frontend
