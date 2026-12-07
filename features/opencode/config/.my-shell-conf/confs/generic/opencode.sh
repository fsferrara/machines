################################################################################
# OPENCODE CONFIGURATION
################################################################################

# Enables a custom OpenCode configuration if the expected directory and file exist
OPENCODE_CONFIG_EXPECTED_DIR="$HOME/.config/opencode/host-specific"
OPENCODE_CONFIG_EXPECTED_FILE="$OPENCODE_CONFIG_EXPECTED_DIR/opencode.json"
if [ -d "$OPENCODE_CONFIG_EXPECTED_DIR" ] && [ -f "$OPENCODE_CONFIG_EXPECTED_FILE" ]; then
    export OPENCODE_CONFIG="$OPENCODE_CONFIG_EXPECTED_FILE"
fi

# Disables free models in OpenCode
OPENCODE_DISABLE_FREE_MODELS=1

# Allows OpenCode to download LSP servers automatically
OPENCODE_DISABLE_LSP_DOWNLOAD=false
