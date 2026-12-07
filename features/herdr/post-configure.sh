#! /usr/bin/env sh

set -e
set -u


#############
# BOOTSTRAP #
#############
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
INITIAL_DIR="$(pwd)"
DESTINATION=${1:-${HOME}}


#############
# CONFIGURE #
#############
printf '\n\n🟢 Starting post-configuration...\n'

printf 'Installing herdr integrations...\n'
${SCRIPT_DIR}/config/.local/bin/herdr-integration-init

exit 0
