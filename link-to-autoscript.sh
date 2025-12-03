#!/bin/bash
# GLEN Integration with AUTO-SCRIPT Main System
# This script integrates GLEN into the complete AUTO-SCRIPT ecosystem
# Compatible with the standard setup: setup1.sh -> menu.sh integration

set -e

clear

echo -e "\033[0;36m"
cat << "EOF"
╔════════════════════════════════════════════════════════╗
║                                                        ║
║   GLEN SYSTEM INTEGRATION WITH AUTO-SCRIPT MAIN       ║
║                                                        ║
║   Linking: Free Internet System + Main VPS Platform   ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
EOF
echo -e "\033[0m"

echo "[*] This script integrates GLEN with your existing AUTO-SCRIPT system"
echo ""

# ============ STEP 1: Verify AUTO-SCRIPT Installation ============
echo -e "\033[1;33m[STEP 1] Verifying AUTO-SCRIPT Installation\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

MENU_DIR="/root/menu"
SSH_DIR="/root/ssh"
XRAY_DIR="/root/xray"

if [ ! -d "$MENU_DIR" ]; then
    echo -e "\033[0;31m[!] AUTO-SCRIPT menu not found at $MENU_DIR\033[0m"
    echo "Please install AUTO-SCRIPT first:"
    echo ""
    echo "Run this command on your VPS:"
    echo 'sysctl -w net.ipv6.conf.all.disable_ipv6=1 && sysctl -w net.ipv6.conf.default.disable_ipv6=1 && apt update && apt install -y bzip2 gzip coreutils screen curl unzip && wget https://raw.githubusercontent.com/NETWORKTWEAKER/AUTO-SCRIPT/master/setup1.sh && chmod +x setup1.sh && sed -i -e '"'"'s/\r$//'"'"' setup1.sh && screen -S setup ./setup1.sh'
    echo ""
    exit 1
fi

echo -e "\033[0;32m[✓] AUTO-SCRIPT menu directory found\033[0m"

# ============ STEP 2: Ensure GLEN Installation ============
echo ""
echo -e "\033[1;33m[STEP 2] Checking GLEN Installation\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

GLEN_DIR="/root/free-internet"

if [ ! -d "$GLEN_DIR" ]; then
    echo -e "\033[0;33m[*] GLEN not found, installing...\033[0m"
    
    # Create GLEN directories
    mkdir -p "$GLEN_DIR"/{accounts,bundles,proxies,logs}
    echo -e "\033[0;32m[✓] Created GLEN directories\033[0m"
    
    # Note: Glen core files should already exist from previous creation
    if [ ! -f "$GLEN_DIR/glen-core.sh" ]; then
        echo -e "\033[0;31m[!] GLEN core files not found\033[0m"
        echo "Run: bash /root/free-internet/setup-glen.sh"
        exit 1
    fi
else
    echo -e "\033[0;32m[✓] GLEN directory found\033[0m"
fi

# ============ STEP 3: Create System Integration Bridge ============
echo ""
echo -e "\033[1;33m[STEP 3] Creating System Integration Bridge\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Create integration script
cat > "$GLEN_DIR/integrate-with-autoscript.sh" << 'INTEGRATION'
#!/bin/bash
# GLEN Auto-Script Integration Bridge
# Dynamically links GLEN to AUTO-SCRIPT menu system

GLEN_DIR="/root/free-internet"
MENU_DIR="/root/menu"
MENU_FILE="${MENU_DIR}/menu.sh"

# Color definitions (match AUTO-SCRIPT colors)
Bred="\e[1;31m"
BGreen='\e[1;32m'
BYellow='\e[1;33m'
BBlue='\e[1;34m'
BPurple='\e[1;35m'
NC='\e[0m'

# Function for GLEN option in AUTO-SCRIPT
glen_option_handler() {
    clear
    if [ -f "${GLEN_DIR}/glen-core.sh" ]; then
        bash "${GLEN_DIR}/glen-core.sh"
    else
        echo -e "${Bred}[!] GLEN not properly installed${NC}"
        echo "Run: bash ${GLEN_DIR}/setup-glen.sh"
        sleep 3
    fi
}

# Export for use in menus
export -f glen_option_handler
export GLEN_DIR

# Return success
return 0 2>/dev/null || exit 0

INTEGRATION

chmod +x "$GLEN_DIR/integrate-with-autoscript.sh"
echo -e "\033[0;32m[✓] Created integration bridge\033[0m"

# ============ STEP 4: Create Wrapper Script ============
echo ""
echo -e "\033[1;33m[STEP 4] Creating AUTO-SCRIPT Menu Wrapper\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Create wrapper that can be sourced by menu.sh
cat > "$GLEN_DIR/autoscript-menu-addon.sh" << 'WRAPPER'
#!/bin/bash
# AUTO-SCRIPT Menu Addon for GLEN
# Source this file in your menu.sh to add GLEN option

# GLEN Menu Function
glen_menu() {
    clear
    if [ -f "/root/free-internet/glen-core.sh" ]; then
        bash /root/free-internet/glen-core.sh
    else
        echo -e "\e[1;31m[!] GLEN not installed\e[0m"
        sleep 2
    fi
}

# Export the function
export -f glen_menu

# Add GLEN launcher function
glen() {
    /root/free-internet/glen-core.sh "$@"
}

export -f glen

WRAPPER

chmod +x "$GLEN_DIR/autoscript-menu-addon.sh"
echo -e "\033[0;32m[✓] Created AUTO-SCRIPT menu addon\033[0m"

# ============ STEP 5: Create Direct Menu Patch ============
echo ""
echo -e "\033[1;33m[STEP 5] Creating Smart Menu Patch\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cat > "$GLEN_DIR/patch-menu-smart.sh" << 'SMARTPATCH'
#!/bin/bash
# Smart AUTO-SCRIPT Menu Patcher
# Safely integrates GLEN while preserving existing menu structure

MENU_FILE="/root/menu/menu.sh"
GLEN_DIR="/root/free-internet"
BACKUP_DIR="/root/backups"

mkdir -p "$BACKUP_DIR"
BACKUP_FILE="${BACKUP_DIR}/menu.sh.backup.$(date +%s)"

# Verify menu exists
if [ ! -f "$MENU_FILE" ]; then
    echo "[!] menu.sh not found"
    exit 1
fi

# Backup original
cp "$MENU_FILE" "$BACKUP_FILE"
echo "[✓] Backup created: $BACKUP_FILE"

# Check if GLEN function already exists
if grep -q "glen_menu()" "$MENU_FILE"; then
    echo "[*] GLEN already integrated in menu.sh"
    exit 0
fi

# Source integration addon before menu operations
echo "[*] Adding GLEN integration to menu.sh"

# Add source statement at the beginning of menu.sh (after shebang)
sed -i '2i\# GLEN Integration\nsource /root/free-internet/autoscript-menu-addon.sh 2>/dev/null || true\n' "$MENU_FILE"

# Add GLEN option to menu display (find echo statements and add after them)
# This looks for menu option display section
if grep -q 'echo.*[0-9].*(' "$MENU_FILE"; then
    # Find a suitable insertion point (before exit option)
    sed -i '/^echo.*0/i\echo -e "\\e[1;32m10.\\e[0m GLEN - Free Internet Unlimited SSH"' "$MENU_FILE" 2>/dev/null || true
fi

# Add case statement for GLEN (find existing case structure)
if grep -q 'case.*choice' "$MENU_FILE" || grep -q 'case $' "$MENU_FILE"; then
    # Add GLEN case before default/exit case
    sed -i '/^[[:space:]]*\*)/i\    10)\n        glen_menu\n        ;;' "$MENU_FILE" 2>/dev/null || true
fi

echo "[✓] Menu patched successfully"
echo "[*] Backup: $BACKUP_FILE"
echo "[*] Test with: bash /root/menu/menu.sh"

SMARTPATCH

chmod +x "$GLEN_DIR/patch-menu-smart.sh"
echo -e "\033[0;32m[✓] Created smart menu patcher\033[0m"

# ============ STEP 6: System Environment Setup ============
echo ""
echo -e "\033[1;33m[STEP 6] Setting Up System Environment\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Add GLEN to bashrc if not already there
if ! grep -q "GLEN_DIR" /root/.bashrc 2>/dev/null; then
    cat >> /root/.bashrc << 'BASHENV'

# ============ GLEN System Integration ============
export GLEN_DIR="/root/free-internet"
export PATH="${GLEN_DIR}:${PATH}"

# GLEN command shortcuts
alias glen="/root/free-internet/glen-core.sh"
alias glen-bundles="/root/free-internet/glen-bundles.sh"
alias glen-proxy="/root/free-internet/glen-proxy.sh"

# GLEN function
glen() {
    if [ -x "/root/free-internet/glen-core.sh" ]; then
        /root/free-internet/glen-core.sh "$@"
    else
        echo "GLEN not installed"
    fi
}

export -f glen

BASHENV

    echo -e "\033[0;32m[✓] Added GLEN to environment variables\033[0m"
fi

# ============ STEP 7: Create System Status Script ============
echo ""
echo -e "\033[1;33m[STEP 7] Creating System Status Monitor\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cat > "$GLEN_DIR/check-system-status.sh" << 'STATUS'
#!/bin/bash
# Check GLEN and AUTO-SCRIPT integration status

echo -e "\033[0;36m═══════════════════════════════════════════════════════\033[0m"
echo -e "\033[0;36m  GLEN + AUTO-SCRIPT System Status Check\033[0m"
echo -e "\033[0;36m═══════════════════════════════════════════════════════\033[0m"

echo ""
echo -e "\033[1;33m[AUTO-SCRIPT Status]\033[0m"
if [ -d "/root/menu" ]; then
    echo -e "\033[0;32m✓ Menu directory\033[0m"
else
    echo -e "\033[0;31m✗ Menu directory NOT found\033[0m"
fi

if [ -d "/root/ssh" ]; then
    echo -e "\033[0;32m✓ SSH module\033[0m"
else
    echo -e "\033[0;31m✗ SSH module NOT found\033[0m"
fi

if [ -d "/root/xray" ]; then
    echo -e "\033[0;32m✓ Xray module\033[0m"
else
    echo -e "\033[0;31m✗ Xray module NOT found\033[0m"
fi

echo ""
echo -e "\033[1;33m[GLEN Status]\033[0m"
if [ -d "/root/free-internet" ]; then
    echo -e "\033[0;32m✓ GLEN directory\033[0m"
else
    echo -e "\033[0;31m✗ GLEN directory NOT found\033[0m"
fi

if [ -f "/root/free-internet/glen-core.sh" ]; then
    echo -e "\033[0;32m✓ Core script\033[0m"
else
    echo -e "\033[0;31m✗ Core script NOT found\033[0m"
fi

if [ -f "/root/free-internet/accounts/accounts.db" ]; then
    COUNT=$(tail -n +2 /root/free-internet/accounts/accounts.db 2>/dev/null | wc -l)
    echo -e "\033[0;32m✓ Accounts database ($COUNT accounts)\033[0m"
else
    echo -e "\033[0;31m✗ Accounts database NOT found\033[0m"
fi

echo ""
echo -e "\033[1;33m[System Integration]\033[0m"
if grep -q "glen" /root/.bashrc 2>/dev/null; then
    echo -e "\033[0;32m✓ Bashrc integration\033[0m"
else
    echo -e "\033[0;31m✗ Bashrc integration NOT configured\033[0m"
fi

if grep -q "glen_menu" /root/menu/menu.sh 2>/dev/null; then
    echo -e "\033[0;32m✓ Menu integration\033[0m"
else
    echo -e "\033[0;33m◊ Menu integration NOT YET applied\033[0m"
fi

echo ""
echo -e "\033[1;33m[Quick Commands]\033[0m"
echo "Start GLEN:"
echo "  $ glen"
echo ""
echo "View accounts:"
echo "  $ glen"
echo "  Select: 2. View Active Accounts"
echo ""
echo "Patch menu:"
echo "  $ bash /root/free-internet/patch-menu-smart.sh"
echo ""
echo "System check:"
echo "  $ bash /root/free-internet/check-system-status.sh"
echo ""
echo -e "\033[0;36m═══════════════════════════════════════════════════════\033[0m"

STATUS

chmod +x "$GLEN_DIR/check-system-status.sh"
echo -e "\033[0;32m[✓] Created system status checker\033[0m"

# ============ STEP 8: Create Quick Links ============
echo ""
echo -e "\033[1;33m[STEP 8] Creating Quick Links\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Create symlinks for easy access
ln -sf "$GLEN_DIR/glen-core.sh" /usr/local/bin/glen 2>/dev/null || true
ln -sf "$GLEN_DIR/glen-bundles.sh" /usr/local/bin/glen-bundles 2>/dev/null || true
ln -sf "$GLEN_DIR/glen-proxy.sh" /usr/local/bin/glen-proxy 2>/dev/null || true
ln -sf "$GLEN_DIR/check-system-status.sh" /usr/local/bin/glen-status 2>/dev/null || true

echo -e "\033[0;32m[✓] Created system symlinks\033[0m"

# Source bashrc
source /root/.bashrc 2>/dev/null || true

# ============ COMPLETION ============
echo ""
echo -e "\033[1;32m"
cat << "DONE"
╔════════════════════════════════════════════════════════╗
║                                                        ║
║    ✓ GLEN INTEGRATION COMPLETE ✓                      ║
║                                                        ║
║  GLEN is now integrated with AUTO-SCRIPT system       ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
DONE
echo -e "\033[0m"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "NEXT STEPS:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "1. Verify integration:"
echo "   $ bash /root/free-internet/check-system-status.sh"
echo ""
echo "2. Start GLEN:"
echo "   $ glen"
echo ""
echo "3. Patch AUTO-SCRIPT menu (optional):"
echo "   $ bash /root/free-internet/patch-menu-smart.sh"
echo ""
echo "4. Test menu integration:"
echo "   $ bash /root/menu/menu.sh"
echo "   Select option 10 (GLEN)"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Documentation:"
echo "  README: /root/free-internet/README.md"
echo "  Quick Start: /root/free-internet/QUICKSTART.txt"
echo "  Complete Guide: /root/free-internet/COMPLETE-GUIDE.md"
echo ""
echo "Status: INTEGRATION COMPLETE"
echo ""
