#!/bin/bash
# GLEN Bundle Management System
# Handles activation bundles for Safaricom and Airtel

BUNDLES_DB="/root/free-internet/bundles/bundles.db"
LOG_FILE="/var/log/glen-bundles.log"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Initialize bundles database
init_bundles() {
    mkdir -p "$(dirname "$BUNDLES_DB")"
    if [ ! -f "$BUNDLES_DB" ]; then
        touch "$BUNDLES_DB"
        echo "# GLEN Bundle Database" > "$BUNDLES_DB"
    fi
}

# Create bundle codes (simulated - you would integrate real SMS/API)
generate_bundle_code() {
    local provider=$1
    local code="GLEN-$(date +%s | tail -c 8)-$provider"
    echo "$code"
}

# Show bundle types
show_bundles_menu() {
    clear
    echo -e "${CYAN}"
    cat << "EOF"
╔════════════════════════════════════════════════════════╗
║        GLEN ACTIVATION BUNDLE MANAGEMENT               ║
║     Network: Safaricom | Airtel                        ║
╚════════════════════════════════════════════════════════╝
EOF
    echo -e "${NC}"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${GREEN}Available Bundles:${NC}"
    echo ""
    echo -e "${CYAN}SAFARICOM BUNDLES${NC}"
    echo -e "${GREEN}1.${NC} SAF-FREE-7D    - 7 Days Free Internet"
    echo -e "${GREEN}2.${NC} SAF-FREE-30D   - 30 Days Unlimited"
    echo -e "${GREEN}3.${NC} SAF-PREMIUM    - Premium + WhatsApp"
    echo ""
    echo -e "${CYAN}AIRTEL BUNDLES${NC}"
    echo -e "${GREEN}4.${NC} AIR-FREE-7D    - 7 Days Free Internet"
    echo -e "${GREEN}5.${NC} AIR-FREE-30D   - 30 Days Unlimited"
    echo -e "${GREEN}6.${NC} AIR-PREMIUM    - Premium + Social Media"
    echo ""
    echo -e "${GREEN}7.${NC} Generate Bundle Code"
    echo -e "${GREEN}8.${NC} Activate Bundle"
    echo -e "${GREEN}9.${NC} View Active Bundles"
    echo -e "${RED}0.${NC} Back"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
}

# Generate activation bundle
generate_bundle() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║   Generate Activation Bundle                           ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    echo -e "${YELLOW}Select Provider:${NC}"
    echo -e "${GREEN}1.${NC} Safaricom"
    echo -e "${GREEN}2.${NC} Airtel"
    read -r provider_choice
    
    if [ "$provider_choice" = "1" ]; then
        PROVIDER="SAF"
        PROVIDER_NAME="Safaricom"
    elif [ "$provider_choice" = "2" ]; then
        PROVIDER="AIR"
        PROVIDER_NAME="Airtel"
    else
        echo -e "${RED}Invalid choice${NC}"
        return
    fi
    
    echo -e "${YELLOW}Select Bundle Type:${NC}"
    echo -e "${GREEN}1.${NC} 7 Days Free"
    echo -e "${GREEN}2.${NC} 30 Days Unlimited"
    echo -e "${GREEN}3.${NC} Premium Bundle"
    read -r bundle_choice
    
    case $bundle_choice in
        1) BUNDLE_TYPE="7D_FREE"; DAYS=7 ;;
        2) BUNDLE_TYPE="30D_UNLIMITED"; DAYS=30 ;;
        3) BUNDLE_TYPE="PREMIUM"; DAYS=60 ;;
        *) echo -e "${RED}Invalid choice${NC}"; return ;;
    esac
    
    # Generate bundle code
    BUNDLE_CODE=$(generate_bundle_code "$PROVIDER")
    EXPIRY=$(date -d "+${DAYS} days" +"%b %d, %Y")
    
    # Store bundle
    echo "${BUNDLE_CODE}:${PROVIDER}:${BUNDLE_TYPE}:${DAYS}:${EXPIRY}:Active:$(date)" >> "$BUNDLES_DB"
    
    # Display bundle
    clear
    echo -e "${CYAN}"
    cat << EOF
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    ACTIVATION BUNDLE GENERATED
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Bundle Code     : ${BUNDLE_CODE}
Provider        : ${PROVIDER_NAME}
Bundle Type     : ${BUNDLE_TYPE}
Duration        : ${DAYS} Days
Expiry Date     : ${EXPIRY}
Status          : ${GREEN}ACTIVE${NC}
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
Activation Instructions
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

For ${PROVIDER_NAME}:

1. SMS Method (Optional):
   Send to: GLEN provider
   Code: ${BUNDLE_CODE}

2. App Method:
   Open GLEN App → Bundles → Enter Code
   ${BUNDLE_CODE}

3. Direct Activation:
   Copy Code: ${BUNDLE_CODE}
   Activate in your account

Benefits:
${GREEN}✓${NC} Unlimited Data for ${DAYS} Days
${GREEN}✓${NC} All Sites Included
${GREEN}✓${NC} No Speed Throttling
${GREEN}✓${NC} 24/7 Support

Status: ${GREEN}READY TO ACTIVATE${NC}
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
EOF
    echo -e "${NC}"
    echo -e "${YELLOW}Press any key to continue...${NC}"
    read -r
}

# Show active bundles
view_active_bundles() {
    clear
    echo -e "${CYAN}╔════════════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║   Active Bundles                                       ║${NC}"
    echo -e "${CYAN}╚════════════════════════════════════════════════════════╝${NC}"
    echo ""
    
    if [ ! -f "$BUNDLES_DB" ] || [ ! -s "$BUNDLES_DB" ]; then
        echo -e "${YELLOW}No active bundles${NC}"
        sleep 2
        return
    fi
    
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    printf "%-20s %-12s %-15s %-10s\n" "Bundle Code" "Provider" "Type" "Days"
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    
    tail -n +2 "$BUNDLES_DB" 2>/dev/null | while IFS=':' read -r code provider type days expiry status timestamp; do
        printf "%-20s %-12s %-15s %-10s\n" "$code" "$provider" "$type" "$days"
    done
    
    echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
    echo -e "${YELLOW}Press any key to continue...${NC}"
    read -r
}

# Main loop
main() {
    init_bundles
    
    while true; do
        show_bundles_menu
        echo -e "${YELLOW}Enter your choice:${NC} "
        read -r choice
        
        case $choice in
            1|2|3|4|5|6) 
                echo -e "${GREEN}✓ Bundle selected${NC}"
                sleep 1
                generate_bundle
                ;;
            7) generate_bundle ;;
            8) echo -e "${YELLOW}Activate bundle - coming soon...${NC}"; sleep 2 ;;
            9) view_active_bundles ;;
            0) break ;;
            *) echo -e "${RED}Invalid option${NC}"; sleep 1 ;;
        esac
    done
}

if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    main
fi
