#! /usr/bin/env sh

set -e
set -u


#############
# BOOTSTRAP #
#############
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
INITIAL_DIR="$(pwd)"


#####################
# CORE INSTALLATION #
#####################
cd "${SCRIPT_DIR}/core"
./install.sh


####################
# REFRESH FEATURES #
####################
printf '\n\n🟢 Refreshing features...\n'
cd "${SCRIPT_DIR}"
for feature in "${SCRIPT_DIR}/features/"*/; do
    cp -f "${SCRIPT_DIR}/core/configure.sh" "${feature}/"
    cp -f "${SCRIPT_DIR}/core/install.sh" "${feature}/"
done


######################
# ESSENTIAL FEATURES #
######################
DEVCONTAINER_FILE="${SCRIPT_DIR}/.devcontainer/devcontainer.json"
if [ -f "$DEVCONTAINER_FILE" ]; then
    FEATURES=$(grep -o '"\./features/[^"]*"' "$DEVCONTAINER_FILE" | sed 's|"\./features/||g' | sed 's|"||g')
    
    for feature in $FEATURES; do
        FEATURE_DIR="${SCRIPT_DIR}/features/${feature}"
        if [ -d "$FEATURE_DIR" ]; then
            printf '\n\n🔧 Installing feature: %s\n' "$feature"
            cd "$FEATURE_DIR"
            ./install.sh
            cd "${SCRIPT_DIR}"
        else
            printf '\n\n⚠️  Feature directory not found: %s\n' "$feature"
        fi
    done
fi

########
# DONE #
########
cd "${INITIAL_DIR}"
printf '\n\n✅ Done!\n'
exit 0;

