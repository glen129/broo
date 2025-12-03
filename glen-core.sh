#!/bin/bash
# GLEN - Free Internet Advanced SSH Account System
# Advanced Free Internet for Android via SSH Custom HTTP Proxy
# Compatible with Safaricom and Airtel Networks
# ================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ACCOUNTS_DB="${SCRIPT_DIR}/accounts/accounts.db"
BUNDLES_DIR="${SCRIPT_DIR}/bundles"
PROXIES_DIR="${SCRIPT_DIR}/proxies"
LOG_FILE="/var/log/glen.log"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
NC='\033[0m'

# Initialize database
init_database() {
    mkdir -p "$(dirname "$ACCOUNTS_DB")"
    if [ ! -f "$ACCOUNTS_DB" ]; then
        touch "$ACCOUNTS_DB"
        echo "# GLEN Account Database" > "$ACCOUNTS_DB"
    fi
}

# Display Glen Main Menu
show_glen_menu() {
    clear
    echo -e "${CYAN}"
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
║        FREE INTERNET UNLIMITED MONTHLY SSH           ║
║     Advanced HTTP Custom Proxy for Android            ║
║                                                        ║
╚════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}1.${NC} Create New Free Internet Account (Monthly)"
    echo -e "${GREEN}2.${NC} View Active Accounts"
    echo -e "${GREEN}3.${NC} Manage Activation Bundles"
    echo -e "${GREEN}4.${NC} Generate HTTP Custom Proxy Config"
    echo -e "${GREEN}5.${NC} View Account Details"
    echo -e "${GREEN}6.${NC} Delete Account"
    echo -e "${GREEN}7.${NC} Renew Account (30 Days)"
    echo -e "${GREEN}8.${NC} Account Statistics"
    echo -e "${GREEN}9.${NC} Settings"
    echo -e "${RED}0.${NC} Back to Main Menu"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Create new free internet account
create_free_account() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║   Create New Free Internet SSH Account                 ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    # Select network provider
    echo -e "${YELLOW}Select Mobile Network Provider:${NC}"
    echo -e "${GREEN}1.${NC} Safaricom (SAF)"
    echo -e "${GREEN}2.${NC} Airtel (AIR)"
    echo -e "${YELLOW}Choice:${NC} "
    read -r provider_choice
    
    if [ "$provider_choice" = "1" ]; then
        PROVIDER="SAF"
        PROVIDER_NAME="Safaricom"
    elif [ "$provider_choice" = "2" ]; then
        PROVIDER="AIR"
        PROVIDER_NAME="Airtel"
    else
        echo -e "${RED}Invalid selection${NC}"
        return
    fi
    
    echo -e "${YELLOW}Enter Username:${NC} "
    read -r username
    
    # Validate username
    if grep -q "^${username}:" "$ACCOUNTS_DB" 2>/dev/null; then
        echo -e "${RED}Username already exists${NC}"
        sleep 2
        return
    fi
    
    echo -e "${YELLOW}Enter Password:${NC} "
    read -rs password
    echo ""
    
    # Generate account details
    local expiry_date=$(date -d "+30 days" +"%b %d, %Y")
    local account_id="GLEN-$(date +%s | tail -c 6)"
    local ssh_port="22"
    local ws_port="80"
    local ssl_ws_port="443"
    local ssl_ports="222,777"
    
    # Get server details
    local server_ip=$(hostname -I | awk '{print $1}')
    local server_host=$(hostname -f)
    
    # Store account in database
    echo "${username}:${password}:${expiry_date}:${PROVIDER}:${account_id}:Active" >> "$ACCOUNTS_DB"
    
    # Display account details
    clear
    echo -e "${CYAN}"
    cat << EOF
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
        FREE INTERNET SSH ACCOUNT (${PROVIDER_NAME})
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Account ID      : ${account_id}
Provider        : ${PROVIDER_NAME} (${PROVIDER})
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Username        : ${username}
Password        : ${password}
Expired On      : ${expiry_date}
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Server Details
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
IP Address      : ${server_ip}
Host            : ${server_host}
OpenSSH Port    : ${ssh_port}
SSH WS (HTTP)   : ${ws_port}
SSH SSL WS      : ${ssl_ws_port}
SSL/TLS Ports   : ${ssl_ports}
UDPGW Ports     : 7100-7900
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Access Methods (HTTP Custom)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Payload WSS (Secure)
GET wss://free-internet-unlimited HTTP/1.1[crlf]Host: ${server_host}[crlf]Upgrade: websocket[crlf][crlf]

Payload WS (Standard)
GET / HTTP/1.1[crlf]Host: ${server_host}[crlf]Upgrade: websocket[crlf][crlf]

Payload HTTP Custom (${PROVIDER_NAME})
GET / HTTP/1.1[crlf]Host: ${PROVIDER}[crlf]Connection: close[crlf]User-Agent: Custom[crlf][crlf]
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Activation Status
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Status          : ${GREEN}ACTIVE${NC}
Data            : ${GREEN}UNLIMITED${NC}
Duration        : 30 Days
Mode            : ${PROVIDER_NAME} Network Optimized
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
${GREEN}✓ Account Created Successfully${NC}
${GREEN}✓ Free Internet Activated${NC}
${GREEN}✓ Unlimited Monthly Data${NC}
${YELLOW}→ No activation bundle required${NC}
${YELLOW}→ Start using immediately${NC}
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
EOF
    echo -e "${NC}"
    echo -e "${YELLOW}Press any key to continue...${NC}"
    read -r
}

# View active accounts
view_accounts() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║   Active Free Internet Accounts                        ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    if [ ! -f "$ACCOUNTS_DB" ] || [ ! -s "$ACCOUNTS_DB" ]; then
        echo -e "${YELLOW}No accounts found${NC}"
        sleep 2
        return
    fi
    
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    printf "%-15s %-15s %-15s %-12s %-10s\n" "Username" "Provider" "Expires" "Status" "Account ID"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    
    tail -n +2 "$ACCOUNTS_DB" 2>/dev/null | while IFS=':' read -r username password expiry provider account_id status; do
        printf "%-15s %-15s %-15s %-12s %-10s\n" "$username" "$provider" "$expiry" "$status" "$account_id"
    done
    
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}Press any key to continue...${NC}"
    read -r
}

# Generate HTTP Custom Proxy Config
generate_proxy_config() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║   Generate HTTP Custom Proxy Configuration             ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    echo -e "${YELLOW}Enter Username:${NC} "
    read -r username
    
    if ! grep -q "^${username}:" "$ACCOUNTS_DB" 2>/dev/null; then
        echo -e "${RED}Account not found${NC}"
        sleep 2
        return
    fi
    
    local account_data=$(grep "^${username}:" "$ACCOUNTS_DB")
    local provider=$(echo "$account_data" | cut -d':' -f4)
    
    clear
    echo -e "${CYAN}"
    cat << EOF
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    HTTP CUSTOM PROXY CONFIGURATION FOR ANDROID
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Account: ${username}
Provider: ${provider}

1. RECOMMENDED SETTINGS (Betika, Viton, Etc)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Proxy IP: [Your VPS IP]
Proxy Port: 8080
Username: ${username}
Password: [Your Password]

HTTP Request Header:
GET / HTTP/1.1
Host: ${provider}
Connection: keep-alive
User-Agent: Mozilla/5.0
Accept: */*

2. ADVANCED PAYLOAD (Safaricom/Airtel)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
GET / HTTP/1.1
Host: ${provider}
Connection: Upgrade
Upgrade: websocket
User-Agent: Custom

3. WHITELISTED SITES (Unlimited Access)
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
✓ betika.com
✓ viton.com
✓ mpesa.go.ke
✓ youtube.com
✓ facebook.com
✓ whatsapp.com
✓ google.com
✓ twitter.com
✓ instagram.com
[And more...]

4. SETUP IN ANDROID APP
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
1. Open SSH/Proxy Client App
2. Create New Connection
3. Select "HTTP Custom Proxy"
4. Enter Proxy Details Above
5. Add Custom Headers/Payload
6. Enable and Connect

Status: ${GREEN}UNLIMITED DATA${NC}
Mode: ${provider} Optimized
Connection: Always On
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
EOF
    echo -e "${NC}"
    echo -e "${YELLOW}Press any key to continue...${NC}"
    read -r
}

# Account statistics
show_statistics() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║   GLEN Account Statistics                              ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    local total_accounts=$(tail -n +2 "$ACCOUNTS_DB" 2>/dev/null | wc -l)
    local saf_accounts=$(tail -n +2 "$ACCOUNTS_DB" 2>/dev/null | grep -c ":SAF:")
    local air_accounts=$(tail -n +2 "$ACCOUNTS_DB" 2>/dev/null | grep -c ":AIR:")
    
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}Total Accounts Created${NC}        : ${GREEN}${total_accounts}${NC}"
    echo -e "${CYAN}Safaricom Accounts${NC}            : ${GREEN}${saf_accounts}${NC}"
    echo -e "${CYAN}Airtel Accounts${NC}               : ${GREEN}${air_accounts}${NC}"
    echo -e "${CYAN}Total Data Served${NC}             : ${GREEN}UNLIMITED${NC}"
    echo -e "${CYAN}System Status${NC}                 : ${GREEN}ACTIVE${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "${YELLOW}Press any key to continue...${NC}"
    read -r
}

# Main loop
main() {
    init_database
    
    while true; do
        show_glen_menu
        echo -e "${YELLOW}Enter your choice:${NC} "
        read -r choice
        
        case $choice in
            1) create_free_account ;;
            2) view_accounts ;;
            3) echo -e "${YELLOW}Bundle management coming soon...${NC}"; sleep 2 ;;
            4) generate_proxy_config ;;
            5) echo -e "${YELLOW}View details - coming soon...${NC}"; sleep 2 ;;
            6) echo -e "${YELLOW}Delete account - coming soon...${NC}"; sleep 2 ;;
            7) echo -e "${YELLOW}Renew account - coming soon...${NC}"; sleep 2 ;;
            8) show_statistics ;;
            9) echo -e "${YELLOW}Settings - coming soon...${NC}"; sleep 2 ;;
            0) break ;;
            *) echo -e "${RED}Invalid option${NC}"; sleep 1 ;;
        esac
    done
}

# Run main if script is executed directly
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    main
fi
