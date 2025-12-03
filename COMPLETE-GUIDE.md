# GLEN - Free Internet Unlimited SSH System
# Complete System Documentation & Setup Guide

## 📋 GLEN System Overview

**GLEN** (Global Endless Internet Networks) is a professional free internet distribution system that provides unlimited monthly SSH accounts for Android devices via HTTP custom proxy bridging. The system is optimized for Safaricom and Airtel networks in Kenya.

### Core Concept
- Users get **completely FREE** unlimited monthly SSH accounts
- No activation bundles required (optional for extended features)
- Professional HTTP custom proxy bridge for Android
- Works across Safaricom and Airtel networks
- Unlimited data - no throttling or restrictions

---

## 🚀 Installation Guide

### Prerequisites
- Linux VPS (Debian/Ubuntu)
- Root access
- Bash shell
- Basic command line knowledge

### Step 1: Download GLEN
```bash
# Navigate to the system directory
cd /root/free-internet

# Or if not installed, clone/download the system
```

### Step 2: Run Complete Installation
```bash
bash setup-glen.sh
```

This will:
- Create directory structure
- Install all core scripts
- Initialize databases
- Create launcher
- Integrate with system
- Verify installation

### Step 3: Verify Installation
```bash
# Start GLEN
glen

# Or
bash /root/free-internet/glen-core.sh
```

### Step 4: Integrate with Menu (Optional)
```bash
# Auto-patch your existing menu.sh
bash /root/free-internet/auto-patch-menu.sh

# Then select option 10 from main menu to launch GLEN
```

---

## 💻 Usage Guide

### Starting GLEN

**Method 1: Terminal Command**
```bash
glen
```

**Method 2: Direct Script**
```bash
bash /root/free-internet/glen-core.sh
```

**Method 3: From Main Menu**
- Run menu.sh
- Select option 10
- GLEN launches automatically

### Creating Free Accounts

**In GLEN Menu:**
1. Select "1. Create New Free Internet Account"
2. Choose network provider:
   - Safaricom (SAF)
   - Airtel (AIR)
3. Enter desired username
4. Enter password
5. Receive account instantly
6. Account valid for 30 days

**Automatic Account Details Include:**
- Account ID
- Provider information
- Server IP and hostname
- All connection ports
- WSS and WS payloads
- SSL/TLS endpoints
- HTTP custom proxy settings

### Android Setup Instructions

**For SSH Client Apps (SSH Raw, JAVA SSH, etc):**

1. **Open SSH App → New Connection**

2. **Configure SSH Connection:**
   ```
   Connection Name: GLEN Free Internet
   Host: [Your VPS IP]
   Port: 22
   Username: [GLEN username]
   Password: [GLEN password]
   ```

3. **Enable HTTP Custom Proxy:**
   ```
   Proxy Type: HTTP
   Proxy Port: 8080
   Authentication: Your GLEN credentials
   ```

4. **Add Custom Payload (Select Provider):**
   
   **For Safaricom:**
   ```
   GET / HTTP/1.1[crlf]Host: SAF[crlf]
   Connection: keep-alive[crlf]
   User-Agent: Custom[crlf][crlf]
   ```

   **For Airtel:**
   ```
   GET / HTTP/1.1[crlf]Host: AIR[crlf]
   Connection: keep-alive[crlf]
   User-Agent: Custom[crlf][crlf]
   ```

   **Universal (Works Everywhere):**
   ```
   GET / HTTP/1.1[crlf]Host: betika.com[crlf]
   Connection: close[crlf]User-Agent: Custom[crlf][crlf]
   ```

5. **Connect:**
   - Enable/toggle the connection
   - Unlimited data activated
   - Start browsing

### Supported Sites (Whitelisted)

Access these sites with **UNLIMITED** data:

**Gaming:**
- betika.com
- viton.com
- mozzartbet.co.ke
- sportpesa.co.ke

**Communication:**
- WhatsApp
- Telegram
- Signal
- Messenger

**Social Media:**
- Facebook
- Instagram
- Twitter
- TikTok
- Reddit

**Video:**
- YouTube
- Netflix
- Dailymotion

**Finance:**
- M-Pesa
- Banking apps
- PayPal

**And many more...**

---

## 🎯 Main Menu Options

### 1. Create New Free Internet Account
- Generate unlimited free monthly accounts
- Choose between Safaricom or Airtel
- Instant activation
- 30-day validity

### 2. View Active Accounts
- List all created accounts
- Display usernames
- Show expiry dates
- Display providers
- Show account IDs

### 3. Manage Activation Bundles
- Create bundle codes
- Generate activation tokens
- Track bundle status
- Support for:
  - 7-day free trials
  - 30-day unlimited
  - Premium bundles

### 4. Generate HTTP Custom Proxy Config
- Create provider-specific payloads
- Display Android setup guide
- Show whitelisted sites
- Provide configuration examples

### 5. View Account Details
- Full account information
- Connection methods
- Server endpoints
- Payload examples

### 6. Delete Account
- Remove old/expired accounts
- Clean up database
- Prevent clutter

### 7. Renew Account (30 Days)
- Extend existing accounts
- Reset expiry date
- Reactivate old accounts

### 8. Account Statistics
- Total accounts created
- Safaricom count
- Airtel count
- System uptime
- Data statistics

### 9. Settings
- System configuration
- Advanced options
- Customization

---

## 📁 System Architecture

```
/root/free-internet/
├── glen-core.sh              Main GLEN system
├── glen-bundles.sh           Bundle management
├── glen-proxy.sh             HTTP proxy bridge
├── setup-glen.sh             Installation script
├── auto-patch-menu.sh        Menu integration
├── glen                      Main launcher
│
├── accounts/
│   ├── accounts.db           Account database
│   └── [account files]
│
├── bundles/
│   ├── bundles.db            Bundle database
│   └── [bundle files]
│
├── proxies/
│   ├── whitelist.conf        Whitelisted sites
│   └── [proxy configs]
│
├── logs/
│   └── [log files]
│
├── README.md                 Full documentation
├── QUICKSTART.txt            Quick start guide
└── MENU-INTEGRATION.txt      Menu integration guide
```

---

## 🔧 Database Structure

### Accounts Database (accounts.db)
```
username:password:expiry_date:provider:account_id:status
john:pass123:Dec 24 2025:SAF:GLEN-654321:Active
jane:secret456:Dec 25 2025:AIR:GLEN-789456:Active
```

### Bundles Database (bundles.db)
```
bundle_code:provider:bundle_type:days:expiry:status:timestamp
GLEN-1234567890-SAF:SAF:7D_FREE:7:Dec 10 2025:Active:2025-12-03 10:30:45
GLEN-9876543210-AIR:AIR:30D_UNLIMITED:30:Jan 02 2026:Active:2025-12-03 11:15:20
```

---

## 📊 Features Breakdown

### Free Internet System ✓
- Unlimited monthly accounts
- No subscription required
- Instant activation
- 30-day validity (renewable)

### Network Support ✓
- Safaricom (SAF) - Optimized
- Airtel (AIR) - Optimized
- Generic ISPs - Fallback

### Proxy Methods ✓
- HTTP Custom Proxy
- WebSocket (WS)
- Secure WebSocket (WSS)
- SSL/TLS

### Account Management ✓
- Create unlimited accounts
- View all accounts
- Renew expired accounts
- Delete old accounts
- Check statistics

### Bundle System ✓
- Bundle code generation
- Multiple bundle types
- Flexible duration
- Easy tracking

### Professional Dashboard ✓
- Clean interface
- Color-coded output
- Organized menus
- Professional formatting

---

## 🛡️ Security

### Account Security
- Individual passwords per account
- Account isolation
- Expiry enforcement
- Automatic cleanup

### Data Protection
- Local database storage
- No external dependencies
- Simple encryption ready
- Backup support

### Network Security
- SSL/TLS support
- Encrypted tunneling
- Custom payload options
- Provider detection

---

## ⚙️ Configuration Files

### Whitelist Configuration (proxies/whitelist.conf)
```conf
# domain|provider|category|status
betika.com|ALL|GAMING|ALLOWED
youtube.com|ALL|VIDEO|ALLOWED
facebook.com|ALL|SOCIAL|ALLOWED
```

### Proxy Rules (proxies/proxy-rules.conf)
- Defines whitelisted sites
- Sets access policies
- Configures provider rules
- Manages data routing

---

## 📝 Command Reference

### Installation
```bash
# Complete setup
bash /root/free-internet/setup-glen.sh

# Quick start
cd /root/free-internet
bash glen-core.sh
```

### Running GLEN
```bash
# From anywhere
glen

# Direct execution
bash /root/free-internet/glen-core.sh

# From menu
bash /root/menu/menu.sh
# Select option 10
```

### Management
```bash
# View accounts
grep "^" /root/free-internet/accounts/accounts.db

# View bundles
grep "^" /root/free-internet/bundles/bundles.db

# Check logs
tail -f /var/log/glen.log
```

### Integration
```bash
# Auto-patch menu
bash /root/free-internet/auto-patch-menu.sh

# Manual integration
cat /root/free-internet/MENU-INTEGRATION.txt
```

---

## 🐛 Troubleshooting

### Account Not Working
- Check expiry date: `grep username /root/free-internet/accounts/accounts.db`
- Verify provider (SAF or AIR)
- Try renewing account (option 7)
- Check network connection

### Connection Issues
- Verify server IP in GLEN account details
- Check SSH port 22 is accessible
- Verify proxy port 8080
- Test payload format
- Try different payload variant

### GLEN Won't Start
- Check installation: `bash /root/free-internet/setup-glen.sh`
- Verify glen-core.sh exists and is executable
- Check disk space
- Verify /root/free-internet directory

### Menu Integration Issues
- Run auto-patcher: `bash /root/free-internet/auto-patch-menu.sh`
- Or manually add (see MENU-INTEGRATION.txt)
- Verify bash syntax
- Test menu.sh directly

---

## 🎓 Best Practices

### For Administrators
1. Regular backup of databases
2. Monitor account usage
3. Cleanup expired accounts periodically
4. Review logs for errors
5. Update whitelisted sites as needed

### For Users
1. Share credentials securely
2. Don't expose server IP publicly
3. Use appropriate payloads for your provider
4. Renew accounts before expiry
5. Test connection before sharing

### For Optimization
1. Add more whitelisted sites as needed
2. Create custom payloads for specific networks
3. Monitor bundle usage
4. Track data consumption
5. Maintain database integrity

---

## 📞 Support Information

### Documentation
- Full README: `/root/free-internet/README.md`
- Quick Start: `/root/free-internet/QUICKSTART.txt`
- Menu Guide: `/root/free-internet/MENU-INTEGRATION.txt`

### System Files
- Main Script: `/root/free-internet/glen-core.sh`
- Bundles: `/root/free-internet/glen-bundles.sh`
- Proxy: `/root/free-internet/glen-proxy.sh`
- Logs: `/var/log/glen*.log`

### For Issues
1. Check documentation first
2. Review logs
3. Verify installation
4. Test components
5. Consult README

---

## 🎯 System Motto

**"Free Internet - Our Power, Our Knowledge, Unlimited Access for All"**

GLEN System is built on the principle of providing free, unlimited internet access to everyone through advanced SSH and proxy technology, making internet freedom accessible to all users regardless of their network provider.

---

## 📈 Future Enhancements

Planned features:
- Web-based management dashboard
- API for programmatic access
- Mobile app integration
- Advanced analytics
- Multi-provider optimization
- Automated bundle generation
- SMS activation system
- Payment integration (optional)
- Real-time monitoring
- Advanced logging

---

## ✅ Checklist for Complete Setup

- [ ] Run `bash /root/free-internet/setup-glen.sh`
- [ ] Verify installation with `glen`
- [ ] Create first test account
- [ ] Generate proxy configuration
- [ ] Test on Android device
- [ ] Run `auto-patch-menu.sh`
- [ ] Verify menu integration
- [ ] Read complete README.md
- [ ] Set up backup system
- [ ] Configure whitelisted sites

---

## 📄 Version Information

- **System:** GLEN v1.0.0
- **Released:** December 3, 2025
- **Status:** Production Ready
- **Compatibility:** Linux (Debian/Ubuntu)
- **Requirements:** Bash, coreutils

---

**GLEN - Free Internet System for Everyone**
*Making unlimited internet access simple, free, and accessible to all*

═══════════════════════════════════════════════════════════════════
