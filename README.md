# GLEN - Free Internet Unlimited Monthly SSH System

**GLEN** is an advanced free internet distribution system built into the AUTO-SCRIPT VPS platform. It provides unlimited monthly SSH accounts for Android devices via HTTP custom proxy bridging, optimized for Safaricom and Airtel networks.

## 🎯 Core Features

### Free Internet System
- ✅ **Unlimited Monthly Accounts** - Completely free SSH accounts
- ✅ **Dual Network Support** - Optimized for Safaricom & Airtel
- ✅ **HTTP Custom Proxy** - Seamless Android integration
- ✅ **No Activation Required** - Instant account creation
- ✅ **Site Whitelisting** - Access to Betika, Viton, YouTube, Facebook, etc.
- ✅ **Professional Dashboard** - Clean, organized account management

### Account Management
- Create unlimited free accounts
- Manage account expiry (30-day cycles)
- View active accounts with details
- Renew expired accounts
- Delete old accounts
- Account statistics and reporting

### Network Optimization
- Safaricom (SAF) - Custom optimized payload
- Airtel (AIR) - Custom optimized payload
- Generic fallback for other ISPs
- Multiple proxy methods (WSS, WS, HTTP)

### Activation Bundles
- 7-day free trials
- 30-day unlimited packages
- Premium bundles with social media access
- SMS-based activation (optional)
- Bundle code generation and tracking

## 📋 System Architecture

```
free-internet/
├── glen-core.sh          # Main GLEN system
├── glen-bundles.sh       # Bundle management
├── glen-proxy.sh         # HTTP proxy bridge
├── install-glen.sh       # Installation script
├── integrate-glen.sh     # Menu integration
├── README.md             # This file
├── accounts/
│   ├── accounts.db       # Account database
│   └── [user files]
├── bundles/
│   ├── bundles.db        # Bundle database
│   └── [bundle codes]
└── proxies/
    ├── proxy-rules.conf  # Whitelisted sites
    └── [config files]
```

## 🚀 Quick Start

### 1. Installation

```bash
# Navigate to free-internet directory
cd /root/free-internet

# Run installation
bash install-glen.sh

# Integrate with system
bash integrate-glen.sh
```

### 2. Starting GLEN

From terminal:
```bash
glen
```

Or directly:
```bash
bash /root/free-internet/glen-core.sh
```

### 3. Create Your First Free Account

1. Select "Create New Free Internet Account"
2. Choose network: Safaricom or Airtel
3. Enter username and password
4. Receive instant account credentials
5. Start using immediately

## 💻 Account Details Format

When you create an account, you receive:

```
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        FREE INTERNET SSH ACCOUNT (SAFARICOM)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Account ID      : GLEN-123456
Provider        : Safaricom (SAF)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Username        : yourname
Password        : yourpass
Expired On      : Dec 24, 2025
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Server Details
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
IP Address      : 46.101.234.241
Host            : vpn.netivosolutions.top
OpenSSH Port    : 22
SSH WS (HTTP)   : 80
SSH SSL WS      : 443
SSL/TLS Ports   : 222,777
UDPGW Ports     : 7100-7900
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

## 🔧 Android Setup Instructions

### For SSH Raw / JAVA SSH / SSH Tunnel Apps:

1. **Open App → New Connection**

2. **Configure SSH Connection:**
   - Connection Name: GLEN Free Internet
   - Host: [Your Server IP]
   - Port: 22
   - Username: [Your GLEN Username]
   - Password: [Your GLEN Password]

3. **Set HTTP Proxy:**
   - Proxy Type: HTTP
   - Proxy Port: 8080
   - Authentication: Enabled (if required)

4. **Add Custom Payload (Choose One):**

   **For Safaricom:**
   ```
   GET / HTTP/1.1[crlf]Host: SAF[crlf]Connection: keep-alive[crlf]User-Agent: Custom[crlf][crlf]
   ```

   **For Airtel:**
   ```
   GET / HTTP/1.1[crlf]Host: AIR[crlf]Connection: keep-alive[crlf]User-Agent: Custom[crlf][crlf]
   ```

   **Universal:**
   ```
   GET / HTTP/1.1[crlf]Host: betika.com[crlf]Connection: close[crlf]User-Agent: Custom[crlf][crlf]
   ```

5. **Connect and Enjoy:**
   - Toggle connection ON
   - Unlimited data activated!
   - No data deduction

## 🌐 Whitelisted Sites (Unlimited Access)

All these sites work with UNLIMITED data:

- **Gaming:** betika.com, viton.com
- **Communication:** WhatsApp, Telegram, Signal
- **Social Media:** Facebook, Instagram, Twitter, Reddit
- **Streaming:** YouTube, Netflix, Spotify
- **Finance:** MPesa, Banking apps
- **Web:** Google, Gmail, GitHub, Stack Overflow
- **News:** BBC, CNN, Medium, LinkedIn

## 📊 GLEN Main Menu Options

```
1. Create New Free Internet Account (Monthly)
   - Select Safaricom or Airtel
   - Get instant credentials
   - Unlimited 30-day access

2. View Active Accounts
   - List all created accounts
   - Check expiry dates
   - View account IDs

3. Manage Activation Bundles
   - Generate bundle codes
   - View bundle types
   - Track activation status

4. Generate HTTP Custom Proxy Config
   - Create custom payloads
   - Provider-specific settings
   - Android setup guide

5. View Account Details
   - Full account information
   - Connection methods
   - Server endpoints

6. Delete Account
   - Remove expired accounts
   - Cleanup old entries

7. Renew Account (30 Days)
   - Extend existing account
   - Reset expiry date

8. Account Statistics
   - Total accounts created
   - Provider breakdown
   - Data served

9. Settings
   - System configuration
   - Advanced options
```

## 🔐 Security Notes

- Passwords are stored locally in database
- Each account is isolated per user
- Expiry enforcement (30 days default)
- Account deletion support
- Renewal functionality

## 📈 Bundle System

### Available Bundles:

**Safaricom Bundles:**
- SAF-FREE-7D: 7 Days Free Internet
- SAF-FREE-30D: 30 Days Unlimited
- SAF-PREMIUM: Premium + WhatsApp

**Airtel Bundles:**
- AIR-FREE-7D: 7 Days Free Internet
- AIR-FREE-30D: 30 Days Unlimited
- AIR-PREMIUM: Premium + Social Media

### Bundle Activation:
1. Generate bundle code
2. Share code with user
3. User activates in app
4. Auto-extension of account validity

## 🛠️ Advanced Features

### Custom Proxy Bridge
- HTTP CONNECT tunneling
- Websocket support (WS/WSS)
- SSL/TLS encryption
- Provider-optimized payloads

### Payload Variations:
- **Basic HTTP:** Simple HTTP/1.1 requests
- **Websocket:** Upgrade protocol
- **SSL/TLS:** Secure connections
- **Provider-Optimized:** Network-specific payloads

## 📝 Command Reference

```bash
# Start GLEN from anywhere
glen

# Direct launch
bash /root/free-internet/glen-core.sh

# Manage bundles
bash /root/free-internet/glen-bundles.sh

# Proxy management
bash /root/free-internet/glen-proxy.sh

# View logs
tail -f /var/log/glen.log
tail -f /var/log/glen-bundles.log
tail -f /var/log/glen-proxy.log
```

## 🐛 Troubleshooting

### Account Not Working:
1. Check expiry date
2. Verify username/password
3. Renew if expired
4. Check network provider selection

### Connection Issues:
1. Verify server IP in app
2. Check port (22 for SSH)
3. Verify payload format
4. Test with different payload

### Bundle Activation:
1. Ensure code is correct
2. Check provider match
3. Verify bundle expiry
4. Renew if expired

## 📞 Support

For issues or customization:
- Check account details
- Verify network provider
- Review payload settings
- Consult Android app documentation

## 🎓 Motto

**"Free Internet - Our Power, Our Knowledge, Unlimited Access for All"**

GLEN System delivers unlimited monthly SSH accounts with professional management, ensuring everyone enjoys free internet access through optimized proxy bridging technology.

---

**Version:** 1.0.0  
**Last Updated:** December 3, 2025  
**Status:** Production Ready  
**Author:** AUTO-SCRIPT GLEN Integration
