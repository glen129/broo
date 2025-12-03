#!/bin/bash
# GLEN Installation and Integration Script
# Integrates Free Internet System into Main Menu

GLEN_DIR="/root/free-internet"
MENU_DIR="/root/menu"
BACKUP_MENU="${MENU_DIR}/menu.sh.backup"

echo -e "\033[0;36m"
cat << "EOF"
╔════════════════════════════════════════════════════════╗
║                                                        ║
║     GLEN - Free Internet System Installer              ║
║     Advanced SSH Free Internet for Android             ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
EOF
echo -e "\033[0m"

# Create directories
echo "[*] Creating GLEN directories..."
mkdir -p "$GLEN_DIR"/{bundles,accounts,proxies,logs}
chmod 755 "$GLEN_DIR"
chmod 755 "$GLEN_DIR"/*

# Install GLEN core
if [ -f "$(dirname "$0")/glen-core.sh" ]; then
    cp "$(dirname "$0")/glen-core.sh" "$GLEN_DIR/glen-core.sh"
    chmod +x "$GLEN_DIR/glen-core.sh"
    echo "[✓] GLEN core installed"
else
    echo "[!] glen-core.sh not found"
fi

# Create standalone GLEN launcher
cat > "$GLEN_DIR/glen" << 'LAUNCHER'
#!/bin/bash
# GLEN Launcher Script
exec "/root/free-internet/glen-core.sh"
LAUNCHER
chmod +x "$GLEN_DIR/glen"

echo "[✓] Installation complete!"
echo "[✓] Start GLEN from main menu: type 'glen'"
