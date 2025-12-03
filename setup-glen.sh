#!/bin/bash
# GLEN Complete Installation & Setup Script
# One-command installation for Free Internet System

set -e

clear

echo -e "\033[0;36m"
cat << "EOF"
╔════════════════════════════════════════════════════════╗
║                                                        ║
║     ██████╗ ██╗     ███████╗███╗   ██╗               ║
║    ██╔════╝ ██║     ██╔════╝████╗  ██║               ║
║    ██║  ███╗██║     █████╗  ██╔██╗ ██║               ║
║    ██║   ██║██║     ██╔══╝  ██║╚██╗██║               ║
║    ╚██████╔╝███████╗███████╗██║ ╚████║               ║
║     ╚═════╝ ╚══════╝╚══════╝╚═╝  ╚═══╝               ║
║                                                        ║
║          COMPLETE SYSTEM INSTALLATION                 ║
║     Free Internet Unlimited Monthly SSH Accounts      ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
EOF
echo -e "\033[0m"

# Configuration
GLEN_DIR="/root/free-internet"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VERSION="1.0.0"
BUILD_DATE=$(date +"%Y-%m-%d %H:%M:%S")

echo "[*] GLEN v${VERSION}"
echo "[*] Installation Date: ${BUILD_DATE}"
echo ""

# ============ STEP 1: Check Requirements ============
echo -e "\033[1;33m[STEP 1] Checking System Requirements\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if ! command -v bash &> /dev/null; then
    echo -e "\033[0;31m[!] Bash not found\033[0m"
    exit 1
fi
echo -e "\033[0;32m[✓] Bash available\033[0m"

if [ ! -d "/root" ]; then
    echo -e "\033[0;31m[!] /root directory not found\033[0m"
    exit 1
fi
echo -e "\033[0;32m[✓] Root directory accessible\033[0m"

echo ""

# ============ STEP 2: Create Directory Structure ============
echo -e "\033[1;33m[STEP 2] Creating Directory Structure\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

mkdir -p "$GLEN_DIR"/{accounts,bundles,proxies,logs,backups}
mkdir -p /var/log/glen

echo -e "\033[0;32m[✓] Created $GLEN_DIR\033[0m"
echo -e "\033[0;32m[✓] Created accounts directory\033[0m"
echo -e "\033[0;32m[✓] Created bundles directory\033[0m"
echo -e "\033[0;32m[✓] Created proxies directory\033[0m"
echo -e "\033[0;32m[✓] Created logs directory\033[0m"

chmod -R 755 "$GLEN_DIR"
echo -e "\033[0;32m[✓] Set permissions\033[0m"

echo ""

# ============ STEP 3: Install Core Scripts ============
echo -e "\033[1;33m[STEP 3] Installing Core Scripts\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Copy scripts
if [ -f "${SCRIPT_DIR}/glen-core.sh" ]; then
    cp "${SCRIPT_DIR}/glen-core.sh" "${GLEN_DIR}/"
    chmod +x "${GLEN_DIR}/glen-core.sh"
    echo -e "\033[0;32m[✓] Installed glen-core.sh\033[0m"
fi

if [ -f "${SCRIPT_DIR}/glen-bundles.sh" ]; then
    cp "${SCRIPT_DIR}/glen-bundles.sh" "${GLEN_DIR}/"
    chmod +x "${GLEN_DIR}/glen-bundles.sh"
    echo -e "\033[0;32m[✓] Installed glen-bundles.sh\033[0m"
fi

if [ -f "${SCRIPT_DIR}/glen-proxy.sh" ]; then
    cp "${SCRIPT_DIR}/glen-proxy.sh" "${GLEN_DIR}/"
    chmod +x "${GLEN_DIR}/glen-proxy.sh"
    echo -e "\033[0;32m[✓] Installed glen-proxy.sh\033[0m"
fi

# Copy configuration files
if [ -f "${SCRIPT_DIR}/proxies/whitelist.conf" ]; then
    cp "${SCRIPT_DIR}/proxies/whitelist.conf" "${GLEN_DIR}/proxies/"
    echo -e "\033[0;32m[✓] Installed whitelist configuration\033[0m"
fi

echo ""

# ============ STEP 4: Create Launcher ============
echo -e "\033[1;33m[STEP 4] Creating GLEN Launcher\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cat > "${GLEN_DIR}/glen" << 'LAUNCHER'
#!/bin/bash
# GLEN Launcher - Free Internet System
exec "/root/free-internet/glen-core.sh"
LAUNCHER

chmod +x "${GLEN_DIR}/glen"
echo -e "\033[0;32m[✓] Created GLEN launcher\033[0m"

# Create symlink for easy access
if [ ! -L "/usr/local/bin/glen" ]; then
    ln -s "${GLEN_DIR}/glen" /usr/local/bin/glen 2>/dev/null || true
    echo -e "\033[0;32m[✓] Created /usr/local/bin/glen symlink\033[0m"
fi

echo ""

# ============ STEP 5: System Integration ============
echo -e "\033[1;33m[STEP 5] System Integration\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Add to bashrc
if ! grep -q "GLEN_DIR=" /root/.bashrc 2>/dev/null; then
    cat >> /root/.bashrc << 'BASHRC'

# GLEN - Free Internet System
export GLEN_DIR="/root/free-internet"
alias glen="/root/free-internet/glen-core.sh"
glen() { /root/free-internet/glen-core.sh "$@"; }
export -f glen

BASHRC
    echo -e "\033[0;32m[✓] Added GLEN to .bashrc\033[0m"
fi

# Source bashrc
source /root/.bashrc 2>/dev/null || true
echo -e "\033[0;32m[✓] Sourced bashrc\033[0m"

echo ""

# ============ STEP 6: Initialize Database ============
echo -e "\033[1;33m[STEP 6] Initializing Databases\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Create accounts database
if [ ! -f "${GLEN_DIR}/accounts/accounts.db" ]; then
    touch "${GLEN_DIR}/accounts/accounts.db"
    echo "# GLEN Account Database - $(date)" > "${GLEN_DIR}/accounts/accounts.db"
    echo -e "\033[0;32m[✓] Created accounts database\033[0m"
fi

# Create bundles database
if [ ! -f "${GLEN_DIR}/bundles/bundles.db" ]; then
    touch "${GLEN_DIR}/bundles/bundles.db"
    echo "# GLEN Bundle Database - $(date)" > "${GLEN_DIR}/bundles/bundles.db"
    echo -e "\033[0;32m[✓] Created bundles database\033[0m"
fi

echo ""

# ============ STEP 7: Create Documentation ============
echo -e "\033[1;33m[STEP 7] Creating Documentation\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Create quick start guide
cat > "${GLEN_DIR}/QUICKSTART.txt" << 'QUICK'
╔════════════════════════════════════════════════════════╗
║              GLEN - QUICK START GUIDE                  ║
╚════════════════════════════════════════════════════════╝

STARTING GLEN:
──────────────
Method 1: From terminal
  $ glen

Method 2: Direct launch
  $ bash /root/free-internet/glen-core.sh

Method 3: From menu (if integrated)
  Select "GLEN - Free Internet System" from main menu

FIRST TIME SETUP:
─────────────────
1. Start GLEN (glen)
2. Select "Create New Free Internet Account"
3. Choose Safaricom or Airtel
4. Enter username and password
5. Receive instant account credentials
6. Share credentials with users

ANDROID SETUP:
──────────────
1. Download SSH client app (SSH Raw, JAVA SSH, or similar)
2. New Connection → HTTP Proxy mode
3. Configure proxy:
   - Proxy IP: [Your VPS IP]
   - Proxy Port: 8080
   - Username: [GLEN username]
   - Password: [GLEN password]
4. Add custom payload (select provider)
5. Connect and enjoy unlimited data!

AVAILABLE OPTIONS:
──────────────────
1. Create New Account (Unlimited monthly)
2. View Active Accounts
3. Manage Activation Bundles
4. Generate HTTP Custom Proxy Config
5. View Account Details
6. Delete Account
7. Renew Account (30 days)
8. Account Statistics
9. Settings

SYSTEM FILES:
──────────────
Main Script     : /root/free-internet/glen-core.sh
Bundles Manager : /root/free-internet/glen-bundles.sh
Proxy Bridge    : /root/free-internet/glen-proxy.sh
Accounts DB     : /root/free-internet/accounts/accounts.db
Bundles DB      : /root/free-internet/bundles/bundles.db
Whitelist       : /root/free-internet/proxies/whitelist.conf

LOGS:
─────
Main Log        : /var/log/glen.log
Bundle Log      : /var/log/glen-bundles.log
Proxy Log       : /var/log/glen-proxy.log

SUPPORT:
────────
For issues:
- Check account expiry date
- Verify network provider (SAF or AIR)
- Review custom payload settings
- Consult README.md for detailed information

For help: cat /root/free-internet/README.md

MOTTO:
──────
"Free Internet - Our Power, Our Knowledge, Unlimited Access"

═════════════════════════════════════════════════════════
QUICK

echo -e "\033[0;32m[✓] Created QUICKSTART guide\033[0m"

echo ""

# ============ STEP 8: Verification ============
echo -e "\033[1;33m[STEP 8] Verification\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Check all files exist
FILES=(
    "${GLEN_DIR}/glen-core.sh"
    "${GLEN_DIR}/glen-bundles.sh"
    "${GLEN_DIR}/glen-proxy.sh"
    "${GLEN_DIR}/glen"
    "${GLEN_DIR}/accounts/accounts.db"
    "${GLEN_DIR}/bundles/bundles.db"
)

all_ok=true
for file in "${FILES[@]}"; do
    if [ -f "$file" ] || [ -d "$file" ]; then
        echo -e "\033[0;32m[✓] $file\033[0m"
    else
        echo -e "\033[0;31m[!] Missing: $file\033[0m"
        all_ok=false
    fi
done

echo ""

# ============ COMPLETION ============
echo -e "\033[1;32m"
cat << "EOF"
╔════════════════════════════════════════════════════════╗
║                                                        ║
║        ✓ GLEN INSTALLATION COMPLETE ✓                 ║
║                                                        ║
║     Free Internet Unlimited Monthly SSH System        ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
EOF
echo -e "\033[0m"

if [ "$all_ok" = true ]; then
    echo -e "\033[0;32m[✓] All components installed successfully!\033[0m"
else
    echo -e "\033[0;31m[!] Some components may be missing\033[0m"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "NEXT STEPS:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "1. Start GLEN now:"
echo "   $ glen"
echo ""
echo "2. Create your first account:"
echo "   - Select option 1"
echo "   - Choose provider (Safaricom/Airtel)"
echo "   - Enter credentials"
echo ""
echo "3. Share accounts with users:"
echo "   - View accounts (option 2)"
echo "   - Generate proxy config (option 4)"
echo ""
echo "4. Integration with main menu:"
echo "   - Run: bash ${SCRIPT_DIR}/menu-integration-guide.sh"
echo ""
echo "5. Read full documentation:"
echo "   - cat ${GLEN_DIR}/README.md"
echo ""
echo "6. Quick start guide:"
echo "   - cat ${GLEN_DIR}/QUICKSTART.txt"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Installation Location: ${GLEN_DIR}"
echo "Installation Date: ${BUILD_DATE}"
echo "Version: ${VERSION}"
echo ""
echo "Status: READY TO USE"
echo ""
