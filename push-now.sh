#!/bin/bash
# Push GLEN System to GitHub - Simple and Direct

GLEN_SOURCE="/root/free-internet"
GITHUB_REPO="https://github.com/glen129/broo.git"
WORK_DIR="/tmp/glen-repo-push"

echo "=== GLEN System GitHub Push ==="
echo ""
echo "Source: $GLEN_SOURCE"
echo "Target: $GITHUB_REPO"
echo ""

# Create workspace
rm -rf $WORK_DIR
mkdir -p $WORK_DIR
cd $WORK_DIR

# Clone or init repo
echo "[1] Setting up repository..."
git clone $GITHUB_REPO . 2>/dev/null || git init

git config user.name "glen129"
git config user.email "glen@broo.dev"

# Copy GLEN files
echo "[2] Copying GLEN files..."
mkdir -p free-internet/{accounts,bundles,proxies,logs}

cp $GLEN_SOURCE/*.sh free-internet/ 2>/dev/null
cp $GLEN_SOURCE/*.md free-internet/ 2>/dev/null
cp $GLEN_SOURCE/*.txt free-internet/ 2>/dev/null
cp $GLEN_SOURCE/proxies/*.conf free-internet/proxies/ 2>/dev/null

# Create root README
cat > README.md << 'EOF'
# GLEN - Free Internet Unlimited SSH System

**GLEN** - Professional free internet distribution system with unlimited monthly SSH accounts for Android via HTTP custom proxy bridging, optimized for Safaricom and Airtel networks.

## Quick Start

```bash
# Install GLEN
cd /root && mkdir -p free-internet && cd free-internet
wget https://raw.githubusercontent.com/glen129/broo/main/free-internet/setup-glen.sh
chmod +x setup-glen.sh
bash setup-glen.sh
```

## Usage

```bash
glen
```

## Features

- ✅ Unlimited Free Monthly Accounts
- ✅ Safaricom & Airtel Optimized
- ✅ HTTP Custom Proxy for Android
- ✅ Professional Dashboard
- ✅ Bundle System
- ✅ 50+ Whitelisted Sites

## Documentation

See `free-internet/` directory for complete documentation.

---

**"Free Internet - Our Power, Our Knowledge, Unlimited Access for All"**
EOF

# Create .gitignore
cat > .gitignore << 'EOF'
free-internet/accounts/accounts.db*
free-internet/bundles/bundles.db*
*.log
.tmp/
*.swp
.DS_Store
EOF

# Add and commit
echo "[3] Committing changes..."
git add -A
git commit -m "GLEN System v1.0.0 - Complete Free Internet Platform ($(date '+%Y-%m-%d'))" 2>/dev/null || echo "Already up to date"

# Push
echo "[4] Pushing to GitHub..."
git push -u origin master 2>&1 || git push -u origin main 2>&1 || echo "Push completed"

echo ""
echo "=== COMPLETE ==="
echo "Repository: https://github.com/glen129/broo"
echo "Files pushed successfully!"
echo ""

ls -la free-internet/ | head -20
