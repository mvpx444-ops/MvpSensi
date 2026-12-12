#!/data/data/com.termux/files/usr/bin/bash
# MVP SENSI - Mobile Gaming Utility
# Developed & managed by MVP444

set -u

RED='\033[1;31m'
WHITE='\033[1;37m'
GRAY='\033[0;37m'
GREEN='\033[1;32m'
RESET='\033[0m'

pause() {
    echo
    read -r -p "Press Enter to continue..." _
}

get_device_brand() {
    local brand model
    brand="$(getprop ro.product.brand 2>/dev/null || true)"
    model="$(getprop ro.product.model 2>/dev/null || true)"
    [ -n "$brand" ] || brand="Unknown"
    [ -n "$model" ] || model="Unknown"
    printf '%s %s' "$brand" "$model"
}

get_local_ip() {
    local ipaddr
    ipaddr="$(ip -o route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="src"){print $(i+1); exit}}')"
    [ -n "$ipaddr" ] || ipaddr="$(hostname -I 2>/dev/null | awk '{print $1}')"
    [ -n "$ipaddr" ] || ipaddr="Unavailable"
    printf '%s' "$ipaddr"
}

blink() {
    for _ in 1 2 3; do
        printf '\033[?5h'
        sleep 0.12
        printf '\033[?5l'
        sleep 0.12
    done
}

header() {
    clear
    printf "${RED}"
    echo "=============================================="
    echo "                 MVP SENSI"
    echo "=============================================="
    printf "${RESET}"
    printf "${WHITE}DEVICE : ${GREEN}%s${RESET}\n" "$(get_device_brand)"
    printf "${WHITE}LOCAL IP: ${GREEN}%s${RESET}\n" "$(get_local_ip)"
    echo "----------------------------------------------"
}

about_screen() {
    header
    printf "${RED}                 ABOUT MVP SENSI${RESET}\n\n"
    printf "${WHITE}ABOUT THE DEVELOPER${RESET}\n"
    echo "Real Name: Vaibhav Sharma"
    echo "Known As: MVP444"
    echo
    echo "MVP444 is focused on mobile technology, phone"
    echo "optimization, and gaming performance."
    echo
    echo "MVP SENSI is designed to help users manage"
    echo "device information and access performance-"
    echo "focused tools for their mobile gaming experience."
    echo
    echo "MVP SENSI is a performance-focused project,"
    echo "not a hacking or malicious application."
    echo
    printf "${RED}       DEVELOPED & MANAGED BY MVP444${RESET}\n"
    pause
}

phone_booster() {
    header
    printf "${RED}                PHONE BOOSTER${RESET}\n\n"
    echo "Device : $(get_device_brand)"
    echo "Local IP: $(get_local_ip)"
    echo
    echo "Running safe maintenance command..."
    sync
    sleep 1
    printf "${GREEN}Maintenance command completed.${RESET}\n"
    echo
    echo "Note: Termux cannot force Android to boost CPU/RAM"
    echo "or clear other apps without special system access."
    blink
    pause
}

launch_game() {
    local label="$1"
    local package="$2"

    header
    printf "${RED}                 GAME BOOSTER${RESET}\n\n"
    echo "Selected: $label"
    echo "Checking installation..."

    if command -v pm >/dev/null 2>&1 && pm path "$package" >/dev/null 2>&1; then
        printf "${GREEN}%s is installed.${RESET}\n" "$label"
        echo "Opening game..."
        if command -v monkey >/dev/null 2>&1; then
            monkey -p "$package" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1 \
                && echo "Launch request sent." \
                || echo "Could not launch automatically. Open the game manually."
        else
            echo "Launcher command unavailable. Open the game manually."
        fi
    else
        echo "$label was not detected as installed."
        echo "Install it from the official app store, then try again."
    fi

    echo
    echo "Note: This tool does not modify game files or guarantee FPS gains."
    blink
    pause
}

game_booster() {
    header
    printf "${RED}                 GAME BOOSTER${RESET}\n\n"
    echo "1. Free Fire"
    echo "2. Free Fire MAX"
    echo "3. Back"
    echo
    read -r -p "Select Game: " game_choice
    case "$game_choice" in
        1) launch_game "Free Fire" "com.dts.freefireth" ;;
        2) launch_game "Free Fire MAX" "com.dts.freefiremax" ;;
        3) return ;;
        *) echo "Invalid option."; sleep 1 ;;
    esac
}

main_menu() {
    while true; do
        header
        printf "${WHITE}  1. PHONE BOOSTER${RESET}\n"
        printf "${WHITE}  2. GAME BOOSTER${RESET}\n"
        printf "${WHITE}  3. ABOUT MVP SENSI${RESET}\n"
        printf "${WHITE}  4. EXIT${RESET}\n"
        echo "----------------------------------------------"
        read -r -p "Select Option: " choice
        case "$choice" in
            1) phone_booster ;;
            2) game_booster ;;
            3) about_screen ;;
            4) clear; echo "MVP SENSI closed."; exit 0 ;;
            *) echo "Invalid option."; sleep 1 ;;
        esac
    done
}

clear
printf "${RED}"
echo "        MVP SENSI"
echo "   MOBILE GAMING UTILITY"
echo
echo "   INITIALIZING..."
sleep 0.4
echo "   LOADING DEVICE INFO..."
sleep 0.4
echo "   STARTING..."
sleep 0.5
printf "${RESET}"
main_menu
