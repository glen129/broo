#!/bin/bash
# GLEN Menu Integration - Add to main menu.sh
# This script integrates GLEN (Free Internet) option into existing menu

GLEN_DIR="/root/free-internet"
MENU_FILE="/root/menu/menu.sh"

# Create menu option template
create_glen_menu_option() {
    cat << 'EOF'

# ============================================
# GLEN - FREE INTERNET SYSTEM OPTION
# ============================================
glen_option() {
    if [ -f "${GLEN_DIR}/glen-core.sh" ]; then
        bash "${GLEN_DIR}/glen-core.sh"
    else
        echo -e "${RED}GLEN not installed${NC}"
        echo "Run: bash ${GLEN_DIR}/install-glen.sh"
        sleep 3
    fi
}

EOF
}

# Create shortcut function
create_glen_shortcut() {
    cat << 'EOF'

# Quick GLEN launcher
glen() {
    if [ -x "/root/free-internet/glen-core.sh" ]; then
        /root/free-internet/glen-core.sh
    else
        echo "GLEN not installed. Run installation first."
    fi
}

# Add to PATH
export PATH="/root/free-internet:$PATH"

EOF
}

echo "[*] Integrating GLEN into system..."

# Add environment variable to profile
if ! grep -q "GLEN_DIR=" /root/.bashrc; then
    echo "export GLEN_DIR='${GLEN_DIR}'" >> /root/.bashrc
fi

# Add shortcut function to bashrc
if ! grep -q "^glen()" /root/.bashrc; then
    create_glen_shortcut >> /root/.bashrc
fi

# Source bashrc
source /root/.bashrc

echo "[✓] GLEN integrated into system"
echo "[✓] You can now type 'glen' to launch from terminal"
echo "[✓] GLEN location: ${GLEN_DIR}"
