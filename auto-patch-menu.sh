#!/bin/bash
# Auto-Patch Menu Script - Automatically integrates GLEN into menu.sh

MENU_FILE="/root/menu/menu.sh"
GLEN_DIR="/root/free-internet"
BACKUP_FILE="${MENU_FILE}.backup.$(date +%s)"

echo -e "\033[0;36m"
cat << "EOF"
╔════════════════════════════════════════════════════════╗
║         GLEN - AUTO MENU PATCHER v1.0                  ║
║      Automatically integrate GLEN into menu.sh         ║
╚════════════════════════════════════════════════════════╝
EOF
echo -e "\033[0m"

# Check if menu.sh exists
if [ ! -f "$MENU_FILE" ]; then
    echo -e "\033[0;31m[!] menu.sh not found at $MENU_FILE\033[0m"
    echo "Please ensure AUTO-SCRIPT is properly installed."
    exit 1
fi

echo "[*] Found menu.sh at: $MENU_FILE"

# Backup original menu
cp "$MENU_FILE" "$BACKUP_FILE"
echo -e "\033[0;32m[✓] Created backup: $BACKUP_FILE\033[0m"

# Check if GLEN is already in menu
if grep -q "glen_menu" "$MENU_FILE"; then
    echo -e "\033[0;33m[*] GLEN already integrated in menu.sh\033[0m"
    echo "Skipping integration..."
    exit 0
fi

echo "[*] Patching menu.sh..."

# Add glen_menu function before main menu
if ! grep -q "^glen_menu()" "$MENU_FILE"; then
    # Find a good place to insert (after functions section, before main loop)
    # Insert after first few lines
    
    GLEN_FUNCTION='
# GLEN - Free Internet System Menu Function
glen_menu() {
    clear
    if [ -f "/root/free-internet/glen-core.sh" ]; then
        bash /root/free-internet/glen-core.sh
    else
        echo -e "${RED}[!] GLEN not installed${NC}"
        echo "Install: bash /root/free-internet/setup-glen.sh"
        sleep 3
    fi
}
'
    
    # Insert after shebang and before other content
    sed -i "1a\\$GLEN_FUNCTION" "$MENU_FILE"
    echo -e "\033[0;32m[✓] Added glen_menu function\033[0m"
fi

# Add GLEN option to menu display (look for echo statements with menu options)
if ! grep -q "GLEN - Free Internet" "$MENU_FILE"; then
    # This is a simple approach - find the last menu option and add after it
    
    GLEN_OPTION='echo -e "${GREEN}10.${NC} GLEN - Free Internet (Unlimited Monthly SSH)"'
    
    # Add before the exit/back option
    if grep -q 'echo.*0.*Exit\|echo.*0.*Back' "$MENU_FILE"; then
        sed -i '/echo.*0.*Exit\|echo.*0.*Back/i\echo -e "${GREEN}10.${NC} GLEN - Free Internet (Unlimited Monthly SSH)"' "$MENU_FILE"
        echo -e "\033[0;32m[✓] Added GLEN menu option\033[0m"
    fi
fi

# Add GLEN case statement (look for existing case statements)
if ! grep -q '10)' "$MENU_FILE" || ! grep -q 'glen_menu' "$MENU_FILE"; then
    
    GLEN_CASE='    10)
        glen_menu
        ;;'
    
    # Find the case statement and add before *) or 0)
    if grep -q 'case.*choice' "$MENU_FILE"; then
        # Insert before the default case
        sed -i '/^\s*\*)$/i\    10)\n        glen_menu\n        ;;' "$MENU_FILE" 2>/dev/null || true
        echo -e "\033[0;32m[✓] Added GLEN case statement\033[0m"
    fi
fi

echo ""
echo -e "\033[1;32m"
cat << "EOF"
╔════════════════════════════════════════════════════════╗
║            MENU PATCHING COMPLETE                      ║
╚════════════════════════════════════════════════════════╝
EOF
echo -e "\033[0m"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "INFORMATION:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Original menu backup: $BACKUP_FILE"
echo "Patched menu: $MENU_FILE"
echo ""
echo "GLEN option: 10. GLEN - Free Internet"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST THE INTEGRATION:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "1. Start the menu:"
echo "   bash /root/menu/menu.sh"
echo ""
echo "2. Select option 10"
echo "3. GLEN should launch"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "RESTORE ORIGINAL (if needed):"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "cp $BACKUP_FILE $MENU_FILE"
echo ""
echo "Status: PATCHING COMPLETE ✓"
echo ""
