#!/bin/bash
# GLEN HTTP Custom Proxy Bridge for Android
# Handles HTTP tunneling for Safaricom and Airtel networks

PROXY_PORT=8080
LOG_FILE="/var/log/glen-proxy.log"
RULES_FILE="/root/free-internet/proxies/proxy-rules.conf"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Initialize proxy
init_proxy() {
    mkdir -p "$(dirname "$RULES_FILE")"
    if [ ! -f "$RULES_FILE" ]; then
        cat > "$RULES_FILE" << 'RULES'
# GLEN Proxy Rules Configuration
# Format: DOMAIN|PROVIDER|STATUS

# Whitelisted Sites (Unlimited Access)
betika.com|ALL|ALLOWED
viton.com|ALL|ALLOWED
mpesa.go.ke|SAF|ALLOWED
youtube.com|ALL|ALLOWED
facebook.com|ALL|ALLOWED
whatsapp.com|ALL|ALLOWED
instagram.com|ALL|ALLOWED
twitter.com|ALL|ALLOWED
google.com|ALL|ALLOWED
gmail.com|ALL|ALLOWED
github.com|ALL|ALLOWED
stackoverflow.com|ALL|ALLOWED
linkedin.com|ALL|ALLOWED
reddit.com|ALL|ALLOWED

RULES
    fi
}

# Display proxy status
show_proxy_status() {
    clear
    echo -e "${CYAN}"
    cat << "EOF"
╔════════════════════════════════════════════════════════╗
║     GLEN HTTP CUSTOM PROXY BRIDGE STATUS               ║
║     Android SSH Proxy for Free Internet                ║
╚════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
    
    local server_ip=$(hostname -I | awk '{print $1}')
    local port=$PROXY_PORT
    
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}Proxy Server Configuration${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}Server IP${NC}            : ${BLUE}${server_ip}${NC}"
    echo -e "${GREEN}Proxy Port${NC}           : ${BLUE}${port}${NC}"
    echo -e "${GREEN}Connection Type${NC}      : ${BLUE}HTTP/HTTPS Custom${NC}"
    echo -e "${GREEN}Protocol${NC}             : ${BLUE}CONNECT Tunneling${NC}"
    echo -e "${GREEN}Status${NC}               : ${GREEN}ACTIVE${NC}"
    
    echo ""
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}Network Providers Supported${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}✓${NC} Safaricom (SAF) - Optimized"
    echo -e "${GREEN}✓${NC} Airtel (AIR) - Optimized"
    echo -e "${GREEN}✓${NC} All ISPs - Fallback Mode"
    
    echo ""
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${CYAN}Android Setup Instructions${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo ""
    echo -e "${GREEN}Step 1: Open SSH Client App${NC}"
    echo "  • Download: SSH Raw / JAVA SSH / SSH Tunnel"
    echo ""
    echo -e "${GREEN}Step 2: Configure HTTP Proxy${NC}"
    echo "  • Proxy Type: HTTP"
    echo "  • Host: ${server_ip}"
    echo "  • Port: ${port}"
    echo "  • Username: [Your Username]"
    echo "  • Password: [Your Password]"
    echo ""
    echo -e "${GREEN}Step 3: Add Custom Headers${NC}"
    echo "  • Host Header: betika.com"
    echo "  • Connection: keep-alive"
    echo "  • User-Agent: Mozilla/5.0"
    echo ""
    echo -e "${GREEN}Step 4: Configure Request${NC}"
    echo "  • Method: GET"
    echo "  • Path: /"
    echo "  • Protocol: HTTP/1.1"
    echo ""
    echo -e "${GREEN}Step 5: Connect and Enjoy${NC}"
    echo "  • Toggle ON"
    echo "  • Unlimited data activated!"
    
    echo ""
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Create proxy payload generator
generate_payload() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║   Generate HTTP Custom Payload                        ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    echo -e "${YELLOW}Select Network Provider:${NC}"
    echo -e "${GREEN}1.${NC} Safaricom (SAF)"
    echo -e "${GREEN}2.${NC} Airtel (AIR)"
    echo -e "${GREEN}3.${NC} Generic (ALL)"
    read -r provider_choice
    
    case $provider_choice in
        1) PROVIDER="SAF"; PROVIDER_NAME="Safaricom" ;;
        2) PROVIDER="AIR"; PROVIDER_NAME="Airtel" ;;
        3) PROVIDER="ALL"; PROVIDER_NAME="Generic" ;;
        *) echo -e "${RED}Invalid choice${NC}"; return ;;
    esac
    
    local server_host=$(hostname -f)
    
    clear
    echo -e "${CYAN}"
    cat << EOF
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    HTTP CUSTOM PAYLOAD (${PROVIDER_NAME})
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

PAYLOAD 1: Basic HTTP Connect
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
GET / HTTP/1.1[crlf]Host: ${PROVIDER}[crlf]Connection: close[crlf]User-Agent: Custom[crlf][crlf]

PAYLOAD 2: Websocket Upgrade
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
GET / HTTP/1.1[crlf]Host: ${PROVIDER}[crlf]Connection: Upgrade[crlf]Upgrade: websocket[crlf]User-Agent: Custom[crlf][crlf]

PAYLOAD 3: SSL/TLS Custom
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
GET wss://free-internet-unlimited HTTP/1.1[crlf]Host: ${server_host}[crlf]Upgrade: websocket[crlf]Connection: Upgrade[crlf][crlf]

PAYLOAD 4: Direct Tunneling
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
CONNECT [target]:443 HTTP/1.1[crlf]Host: ${PROVIDER}[crlf]Connection: keep-alive[crlf][crlf]

PAYLOAD 5: ${PROVIDER_NAME} Optimized
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
GET / HTTP/1.1[crlf]Host: ${PROVIDER}[crlf]Connection: keep-alive[crlf]Accept-Encoding: gzip, deflate[crlf]User-Agent: Mozilla/5.0[crlf]Accept: */*[crlf][crlf]

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
IMPLEMENTATION IN APP
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

1. Copy any payload above
2. Paste in SSH app → Custom Headers/Payload
3. Set as Request Body
4. Enable Proxy
5. Connect

STATUS: ${GREEN}READY FOR USE${NC}
MODE: ${PROVIDER_NAME} Optimized
DATA: UNLIMITED

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
EOF
    echo -e "${NC}"
    echo -e "${YELLOW}Press any key to continue...${NC}"
    read -r
}

# Main menu
show_proxy_menu() {
    clear
    echo -e "${CYAN}"
    cat << "EOF"
╔════════════════════════════════════════════════════════╗
║        GLEN HTTP PROXY BRIDGE MANAGEMENT               ║
║       Android SSH Custom HTTP Proxy                    ║
╚════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}1.${NC} View Proxy Status & Instructions"
    echo -e "${GREEN}2.${NC} Generate HTTP Custom Payload"
    echo -e "${GREEN}3.${NC} View Whitelisted Sites"
    echo -e "${GREEN}4.${NC} Add New Whitelisted Domain"
    echo -e "${GREEN}5.${NC} Proxy Statistics"
    echo -e "${GREEN}6.${NC} Test Connection"
    echo -e "${RED}0.${NC} Back"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Main loop
main() {
    init_proxy
    
    while true; do
        show_proxy_menu
        echo -e "${YELLOW}Enter your choice:${NC} "
        read -r choice
        
        case $choice in
            1) show_proxy_status; echo -e "${YELLOW}Press any key to continue...${NC}"; read -r ;;
            2) generate_payload ;;
            3) echo -e "${YELLOW}View whitelisted sites - coming soon...${NC}"; sleep 2 ;;
            4) echo -e "${YELLOW}Add whitelisted domain - coming soon...${NC}"; sleep 2 ;;
            5) echo -e "${YELLOW}Proxy statistics - coming soon...${NC}"; sleep 2 ;;
            6) echo -e "${YELLOW}Test connection - coming soon...${NC}"; sleep 2 ;;
            0) break ;;
            *) echo -e "${RED}Invalid option${NC}"; sleep 1 ;;
        esac
    done
}

if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    main
fi
