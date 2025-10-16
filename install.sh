#!/usr/bin/env bash

# Installation script for claudemcp
# Installs the claudemcp command to a location in your PATH

set -euo pipefail

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"

echo -e "${BLUE}Installing claudemcp...${NC}"

# Check if claude CLI is available
if ! command -v claude &> /dev/null; then
    echo -e "${YELLOW}Warning: 'claude' CLI not found${NC}"
    echo "You'll need to install Claude Code CLI for claudemcp to work:"
    echo "  https://docs.claude.com/en/docs/claude-code"
    echo ""
fi

# Create install directory if it doesn't exist
if [[ ! -d "$INSTALL_DIR" ]]; then
    echo -e "${BLUE}Creating $INSTALL_DIR${NC}"
    mkdir -p "$INSTALL_DIR"
fi

# Create a wrapper script that references this repo
cat > "$INSTALL_DIR/claudemcp" << EOF
#!/usr/bin/env bash
# claudemcp wrapper - calls the actual script in the repo
exec "$SCRIPT_DIR/claudemcp" "\$@"
EOF

chmod +x "$INSTALL_DIR/claudemcp"

echo -e "${GREEN}✓ Installed to $INSTALL_DIR/claudemcp${NC}"

# Check if install dir is in PATH
if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo ""
    echo -e "${YELLOW}Note: $INSTALL_DIR is not in your PATH${NC}"
    echo "Add this to your ~/.bashrc or ~/.zshrc:"
    echo ""
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
    echo ""
else
    echo -e "${GREEN}✓ $INSTALL_DIR is in your PATH${NC}"
fi

echo ""
echo -e "${GREEN}Installation complete!${NC}"
echo ""
echo "Usage examples:"
echo "  claudemcp \"install notion\""
echo "  claudemcp --execute \"add github integration\""
echo "  claudemcp --help"
echo ""
