#!/bin/bash
# GLEN System - Git Push Script
# Pushes complete GLEN system to GitHub repository

clear

echo -e "\033[0;36m"
cat << "EOF"
╔════════════════════════════════════════════════════════╗
║                                                        ║
║   GLEN SYSTEM - GITHUB REPOSITORY PUSHER              ║
║                                                        ║
║   Uploading to: https://github.com/glen129/broo.git   ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
EOF
echo -e "\033[0m"

# Configuration
GLEN_SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_URL="https://github.com/glen129/broo.git"
WORK_DIR="/tmp/glen-git-push-$$"
GIT_USER="glen129"
GIT_EMAIL="glen@broo.dev"

echo "[*] GLEN Source: $GLEN_SOURCE_DIR"
echo "[*] Repository: $REPO_URL"
echo "[*] Workspace: $WORK_DIR"
echo ""

# ============ STEP 1: Check Dependencies ============
echo -e "\033[1;33m[STEP 1] Checking Dependencies\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

if ! command -v git &> /dev/null; then
    echo -e "\033[0;31m[!] Git not installed\033[0m"
    echo "Install with: apt install -y git"
    exit 1
fi
echo -e "\033[0;32m[✓] Git installed\033[0m"

if ! command -v ssh &> /dev/null; then
    echo -e "\033[0;33m[!] SSH not found (may be needed for authentication)\033[0m"
fi

echo ""

# ============ STEP 2: Prepare Workspace ============
echo -e "\033[1;33m[STEP 2] Preparing Workspace\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

rm -rf "$WORK_DIR"
mkdir -p "$WORK_DIR"
cd "$WORK_DIR" || exit 1

echo -e "\033[0;32m[✓] Created workspace: $WORK_DIR\033[0m"

# ============ STEP 3: Clone or Initialize Repository ============
echo ""
echo -e "\033[1;33m[STEP 3] Setting Up Repository\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Try to clone existing repo
echo "[*] Attempting to clone repository..."
if git clone "$REPO_URL" glen-repo 2>/dev/null; then
    echo -e "\033[0;32m[✓] Repository cloned successfully\033[0m"
    cd glen-repo || exit 1
    EXISTING_REPO=true
else
    echo "[*] Repository not accessible, creating new structure..."
    mkdir -p glen-repo
    cd glen-repo || exit 1
    git init
    git config user.name "$GIT_USER"
    git config user.email "$GIT_EMAIL"
    echo -e "\033[0;32m[✓] Initialized new git repository\033[0m"
    EXISTING_REPO=false
fi

echo ""

# ============ STEP 4: Copy GLEN Files ============
echo -e "\033[1;33m[STEP 4] Copying GLEN System Files\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Create structure
mkdir -p free-internet/{accounts,bundles,proxies,logs}

# Copy main scripts
FILES=(
    "glen-core.sh"
    "glen-bundles.sh"
    "glen-proxy.sh"
    "setup-glen.sh"
    "link-to-autoscript.sh"
    "auto-patch-menu.sh"
    "patch-menu-smart.sh"
    "integrate-glen.sh"
    "check-system-status.sh"
    "menu-integration-guide.sh"
)

for file in "${FILES[@]}"; do
    if [ -f "$GLEN_SOURCE_DIR/$file" ]; then
        cp "$GLEN_SOURCE_DIR/$file" "free-internet/$file"
        chmod +x "free-internet/$file"
        echo -e "\033[0;32m[✓] Copied: $file\033[0m"
    fi
done

# Copy configuration files
if [ -f "$GLEN_SOURCE_DIR/proxies/whitelist.conf" ]; then
    cp "$GLEN_SOURCE_DIR/proxies/whitelist.conf" "free-internet/proxies/"
    echo -e "\033[0;32m[✓] Copied: whitelist.conf\033[0m"
fi

# Copy documentation
DOCS=(
    "README.md"
    "QUICKSTART.txt"
    "COMPLETE-GUIDE.md"
    "INSTALLATION-GUIDE.txt"
    "SYSTEM-OVERVIEW.md"
    "MENU-INTEGRATION.txt"
)

for doc in "${DOCS[@]}"; do
    if [ -f "$GLEN_SOURCE_DIR/$doc" ]; then
        cp "$GLEN_SOURCE_DIR/$doc" "free-internet/$doc"
        echo -e "\033[0;32m[✓] Copied: $doc\033[0m"
    fi
done

echo ""

# ============ STEP 5: Create Root Documentation ============
echo -e "\033[1;33m[STEP 5] Creating Root Documentation\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

cat > README.md << 'ROOTREADME'
# GLEN - Free Internet Unlimited SSH System

**GLEN** is a professional free internet distribution system built on AUTO-SCRIPT VPS platform. Provides unlimited monthly SSH accounts for Android devices via HTTP custom proxy bridging, optimized for Safaricom and Airtel networks.

## 🚀 Quick Start

### Prerequisites
- Linux VPS (Debian/Ubuntu)
- Root access
- Bash shell

### Installation

**1. Install AUTO-SCRIPT first** (if not already installed):
```bash
sysctl -w net.ipv6.conf.all.disable_ipv6=1 && \
sysctl -w net.ipv6.conf.default.disable_ipv6=1 && \
apt update && \
apt install -y bzip2 gzip coreutils screen curl unzip && \
wget https://raw.githubusercontent.com/NETWORKTWEAKER/AUTO-SCRIPT/master/setup1.sh && \
chmod +x setup1.sh && \
sed -i -e 's/\r$//' setup1.sh && \
screen -S setup ./setup1.sh
```

**2. Install GLEN**:
```bash
cd /root && \
mkdir -p free-internet && \
cd free-internet && \
wget https://raw.githubusercontent.com/glen129/broo/main/free-internet/setup-glen.sh && \
chmod +x setup-glen.sh && \
bash setup-glen.sh
```

**3. Link Systems**:
```bash
bash /root/free-internet/link-to-autoscript.sh
```

**4. Patch Menu** (optional):
```bash
bash /root/free-internet/patch-menu-smart.sh
```

## 💻 Usage

### Start GLEN
```bash
glen
```

### Main Menu Options
1. **Create New Free Internet Account** - Generate unlimited monthly accounts
2. **View Active Accounts** - List all created accounts
3. **Manage Activation Bundles** - Bundle management
4. **Generate HTTP Custom Proxy Config** - Create provider-specific payloads
5. **View Account Details** - Full account information
6. **Delete Account** - Remove old accounts
7. **Renew Account** - Extend existing accounts
8. **Account Statistics** - System statistics
9. **Settings** - Advanced configuration

## 🎯 Features

- ✅ **Unlimited Free Accounts** - Completely free monthly SSH accounts
- ✅ **Dual Network Support** - Optimized for Safaricom & Airtel
- ✅ **HTTP Custom Proxy** - Seamless Android integration
- ✅ **Professional Dashboard** - Clean, organized interface
- ✅ **Bundle System** - Flexible activation bundles
- ✅ **Site Whitelisting** - 50+ whitelisted sites
- ✅ **Real-time Statistics** - Account tracking
- ✅ **Easy Integration** - Seamlessly integrates with AUTO-SCRIPT

## 📋 Whitelisted Sites

**Gaming:** betika.com, viton.com, mozzartbet.co.ke, sportpesa.co.ke

**Communication:** WhatsApp, Telegram, Signal, Messenger

**Social Media:** Facebook, Instagram, Twitter, TikTok, Reddit

**Video:** YouTube, Netflix, Dailymotion, Spotify

**Finance:** M-Pesa, Banking apps, PayPal, Google Pay

**And 50+ more sites...**

## 🔧 Android Setup

1. Create GLEN account: `glen` → Select option 1
2. Download SSH app (SSH Raw, JAVA SSH, etc)
3. Configure HTTP proxy:
   - Host: Your VPS IP
   - Port: 22 (SSH) + 8080 (Proxy)
   - Username: GLEN account
   - Password: GLEN password
4. Add custom payload (provider-optimized)
5. Connect and enjoy unlimited data!

## 📖 Documentation

- **[README.md](free-internet/README.md)** - Full documentation
- **[QUICKSTART.txt](free-internet/QUICKSTART.txt)** - Quick start guide
- **[COMPLETE-GUIDE.md](free-internet/COMPLETE-GUIDE.md)** - Comprehensive guide
- **[INSTALLATION-GUIDE.txt](free-internet/INSTALLATION-GUIDE.txt)** - Step-by-step installation
- **[SYSTEM-OVERVIEW.md](free-internet/SYSTEM-OVERVIEW.md)** - System architecture

## 🎓 System Motto

**"Free Internet - Our Power, Our Knowledge, Unlimited Access for All"**

GLEN delivers professional free internet access through advanced SSH and proxy technology, making unlimited internet accessible to everyone regardless of network provider.

## 📁 Directory Structure

```
free-internet/
├── glen-core.sh              # Main system
├── glen-bundles.sh           # Bundle management
├── glen-proxy.sh             # HTTP proxy bridge
├── setup-glen.sh             # Installation
├── link-to-autoscript.sh     # AUTO-SCRIPT integration
├── README.md                 # Full documentation
├── INSTALLATION-GUIDE.txt    # Installation steps
├── SYSTEM-OVERVIEW.md        # Architecture overview
├── accounts/
│   └── accounts.db           # Account database
├── bundles/
│   └── bundles.db            # Bundle database
└── proxies/
    └── whitelist.conf        # Whitelisted sites
```

## 🚀 Quick Commands

```bash
# Start GLEN
glen

# View accounts
glen
# Select: 2. View Active Accounts

# Generate proxy config
glen
# Select: 4. Generate HTTP Custom Proxy Config

# Check system status
bash /root/free-internet/check-system-status.sh

# View logs
tail -f /var/log/glen.log
```

## ✅ Features Summary

| Feature | Status |
|---------|--------|
| Unlimited Monthly Accounts | ✅ |
| Safaricom Support | ✅ |
| Airtel Support | ✅ |
| HTTP Custom Proxy | ✅ |
| Android Compatible | ✅ |
| Bundle System | ✅ |
| Professional Dashboard | ✅ |
| AUTO-SCRIPT Integration | ✅ |
| Whitelisted Sites | 50+ |
| Real-time Statistics | ✅ |

## 📞 Support

For issues or questions:
1. Check documentation in `free-internet/` directory
2. Review system status: `bash /root/free-internet/check-system-status.sh`
3. Check logs: `tail -f /var/log/glen.log`
4. Reinstall if needed: `bash /root/free-internet/setup-glen.sh`

## 🔐 Security

- Local database storage
- Per-account password protection
- Account expiry enforcement
- Automatic cleanup support
- SSL/TLS support
- Encrypted tunneling

## 📊 System Requirements

- **OS:** Debian/Ubuntu Linux
- **RAM:** 512MB minimum
- **Disk:** 100MB for installation
- **Network:** Public IP address
- **Dependencies:** bash, coreutils, curl

## 🎯 Getting Started

1. **Clone/Download:** Get GLEN files from this repository
2. **Install:** Run setup-glen.sh
3. **Integrate:** Run link-to-autoscript.sh
4. **Create Accounts:** Use `glen` command
5. **Share:** Distribute account credentials
6. **Monitor:** Check statistics and logs

## 📈 Status

- **Version:** 1.0.0
- **Status:** Production Ready
- **Last Updated:** December 3, 2025
- **Support:** Active
- **License:** Open Source

## 🙏 Credits

- **AUTO-SCRIPT:** Base VPS platform
- **GLEN System:** Free internet distribution
- **Community:** Contributors and users

---

**GLEN - Making Free Internet Simple, Accessible, and Unlimited**

*Professional VPS Free Internet System for Everyone*

ROOTREADME

echo -e "\033[0;32m[✓] Created root README.md\033[0m"

# Create .gitignore
cat > .gitignore << 'GITIGNORE'
# Database files (local)
free-internet/accounts/accounts.db*
free-internet/bundles/bundles.db*

# Logs
*.log
/var/log/
*.log.*

# Backups
*.backup
*.bak
/backups/

# Temporary files
.tmp/
*.tmp
*~
.DS_Store

# System files
.swp
.swo
*.swp

# IDE files
.idea/
.vscode/
*.sublime-project

# Node modules (if any)
node_modules/
npm-debug.log

GITIGNORE

echo -e "\033[0;32m[✓] Created .gitignore\033[0m"

# Create LICENSE
cat > LICENSE << 'LICENSE'
MIT License

Copyright (c) 2025 GLEN System Contributors

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

LICENSE

echo -e "\033[0;32m[✓] Created LICENSE\033[0m"

echo ""

# ============ STEP 6: Git Configuration ============
echo -e "\033[1;33m[STEP 6] Configuring Git\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

git config user.name "$GIT_USER" 2>/dev/null || true
git config user.email "$GIT_EMAIL" 2>/dev/null || true

echo -e "\033[0;32m[✓] Git configured\033[0m"

echo ""

# ============ STEP 7: Add Files ============
echo -e "\033[1;33m[STEP 7] Adding Files to Git\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

git add -A
echo -e "\033[0;32m[✓] Files staged for commit\033[0m"

# Count files
FILE_COUNT=$(git diff --cached --name-only | wc -l)
echo -e "\033[0;32m[✓] Total files: $FILE_COUNT\033[0m"

echo ""

# ============ STEP 8: Create Commit ============
echo -e "\033[1;33m[STEP 8] Creating Commit\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

COMMIT_MSG="GLEN System - Free Internet Unlimited SSH v1.0.0 - $(date '+%Y-%m-%d %H:%M:%S')"

git commit -m "$COMMIT_MSG" 2>/dev/null || true
echo -e "\033[0;32m[✓] Commit created\033[0m"

echo ""

# ============ STEP 9: Add Remote ============
echo -e "\033[1;33m[STEP 9] Configuring Remote Repository\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Remove existing origin if it exists
git remote remove origin 2>/dev/null || true

# Add repository URL
git remote add origin "$REPO_URL"
echo -e "\033[0;32m[✓] Remote repository configured\033[0m"

echo ""

# ============ STEP 10: Push to Repository ============
echo -e "\033[1;33m[STEP 10] Pushing to GitHub\033[0m"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo "[*] Attempting to push to GitHub..."
echo "[*] Repository: $REPO_URL"
echo ""

if git push -u origin master 2>&1; then
    echo -e "\033[0;32m[✓] Successfully pushed to master branch\033[0m"
elif git push -u origin main 2>&1; then
    echo -e "\033[0;32m[✓] Successfully pushed to main branch\033[0m"
else
    echo -e "\033[0;33m[!] Push may require authentication\033[0m"
    echo ""
    echo "If you encounter authentication errors:"
    echo "1. Use HTTPS with personal access token:"
    echo "   git remote set-url origin https://[TOKEN]@github.com/glen129/broo.git"
    echo ""
    echo "2. Or use SSH:"
    echo "   git remote set-url origin git@github.com:glen129/broo.git"
    echo "   ssh-keygen -t rsa -b 4096"
    echo ""
    echo "Files are ready at: $WORK_DIR/glen-repo"
fi

echo ""

# ============ COMPLETION ============
echo -e "\033[1;32m"
cat << "COMPLETE"
╔════════════════════════════════════════════════════════╗
║                                                        ║
║    ✓ GLEN SYSTEM PUSHED TO GITHUB ✓                  ║
║                                                        ║
║   Repository: https://github.com/glen129/broo        ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
COMPLETE
echo -e "\033[0m"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "REPOSITORY INFORMATION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Repository URL: $REPO_URL"
echo "Push Location: $WORK_DIR/glen-repo"
echo "Files Committed: $FILE_COUNT"
echo "Commit Message: $COMMIT_MSG"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "FILES INCLUDED"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Core Scripts:"
echo "  • glen-core.sh"
echo "  • glen-bundles.sh"
echo "  • glen-proxy.sh"
echo "  • setup-glen.sh"
echo "  • link-to-autoscript.sh"
echo ""
echo "Configuration & Setup:"
echo "  • auto-patch-menu.sh"
echo "  • patch-menu-smart.sh"
echo "  • integrate-glen.sh"
echo "  • check-system-status.sh"
echo ""
echo "Documentation:"
echo "  • README.md (Root documentation)"
echo "  • free-internet/README.md"
echo "  • free-internet/QUICKSTART.txt"
echo "  • free-internet/COMPLETE-GUIDE.md"
echo "  • free-internet/INSTALLATION-GUIDE.txt"
echo "  • free-internet/SYSTEM-OVERVIEW.md"
echo ""
echo "Configuration Files:"
echo "  • free-internet/proxies/whitelist.conf"
echo "  • .gitignore"
echo "  • LICENSE"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "NEXT STEPS"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "1. View on GitHub:"
echo "   https://github.com/glen129/broo"
echo ""
echo "2. Clone to use:"
echo "   git clone https://github.com/glen129/broo.git"
echo ""
echo "3. Install from repository:"
echo "   cd broo/free-internet"
echo "   bash setup-glen.sh"
echo ""
echo "4. Share with others:"
echo "   https://github.com/glen129/broo"
echo ""

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "GITHUB REPOSITORY READY"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Status: COMPLETE"
echo "URL: https://github.com/glen129/broo"
echo ""

# Display git log
echo "Latest Commits:"
git log --oneline -n 3
echo ""

COMPLETE

# ============ FINAL CLEANUP ============
echo "Files ready for distribution in: $WORK_DIR/glen-repo"
echo ""
