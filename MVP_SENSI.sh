#!/data/data/com.termux/files/usr/bin/bash
# MVP SENSI - stable interactive menu + logo
RED='\033[1;31m'; BLUE='\033[1;34m'; GREEN='\033[1;32m'
WHITE='\033[1;37m'; YELLOW='\033[1;33m'; RESET='\033[0m'
APP_DIR="$HOME/.mvp_sensi"
LOGO="$APP_DIR/MVP_SENSI_LOGO.jpg"

read_tty() {
  local prompt="$1"
  printf "%b" "$prompt"
  IFS= read -r REPLY </dev/tty
}

pause_enter() {
  read_tty "\n${YELLOW}PRESS ENTER TO CONTINUE... ${RESET}"
}

device_info() {
  local brand model ip
  brand="$(getprop ro.product.brand 2>/dev/null)"; model="$(getprop ro.product.model 2>/dev/null)"
  [ -n "$brand" ] || brand="Unknown"; [ -n "$model" ] || model="Unknown"
  ip="$(ip route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<=NF;i++) if($i=="src"){print $(i+1); exit}}')"
  [ -n "$ip" ] || ip="Unavailable"
  printf '%s %s|%s' "$brand" "$model" "$ip"
}

show_logo() {
  if command -v chafa >/dev/null 2>&1 && [ -f "$LOGO" ]; then
    chafa --format symbols --colors full --size 38x16 "$LOGO" 2>/dev/null
    printf "\n"
  else
    printf "${RED}             [ MVP SENSI LOGO ]${RESET}\n"
    printf "${YELLOW}Logo renderer unavailable. Install with: pkg install chafa${RESET}\n"
  fi
}

draw_header() {
  local info brand_model ip
  info="$(device_info)"; brand_model="${info%%|*}"; ip="${info#*|}"
  printf "${RED}================================================${RESET}\n"
  printf "${RED}                    MVP SENSI${RESET}\n"
  printf "${RED}================================================${RESET}\n"
  printf "${WHITE}DEVICE : ${GREEN}%s${RESET}\n" "$brand_model"
  printf "${WHITE}LOCAL IP: ${GREEN}%s${RESET}\n" "$ip"
  printf "${WHITE}------------------------------------------------${RESET}\n"
}

loading_effect() {
  local label="$1" i j
  printf "\n${YELLOW}%s${RESET}\n" "$label"
  for ((i=1; i<=18; i++)); do
    printf "\r${BLUE}Loading [${WHITE}"
    for ((j=1; j<=((i%5)+1); j++)); do printf "#"; done
    printf "${BLUE}] %02d/18 sec${RESET} " "$i"
    sleep 1
  done
  printf "\n"
}

rgb_flash() {
  printf '\033[2J\033[H'; printf "${RED}                 MVP SENSI${RESET}\n"; sleep 0.35
  printf '\033[2J\033[H'; printf "${BLUE}                 MVP SENSI${RESET}\n"; sleep 0.35
  printf '\033[2J\033[H'; printf "${WHITE}                 MVP SENSI${RESET}\n"; sleep 0.35
  printf '\033[2J\033[H'
}

finish_action() {
  loading_effect "$1"
  rgb_flash
  printf "${GREEN}                    DONE${RESET}\n"
  pause_enter
}

phone_booster() {
  printf "\n${WHITE}Running safe phone maintenance...${RESET}\n"
  sync
  finish_action "Phone maintenance"
  printf "${YELLOW}Note: This does not force CPU/GPU/RAM boosting or guarantee extra FPS.${RESET}\n"
  pause_enter
}

launch_game() {
  local package="$1" game="$2"
  printf "\n${WHITE}Checking %s...${RESET}\n" "$game"
  if command -v pm >/dev/null 2>&1 && pm path "$package" >/dev/null 2>&1; then
    printf "${GREEN}%s detected.${RESET}\n" "$game"
    if command -v monkey >/dev/null 2>&1; then
      monkey -p "$package" -c android.intent.category.LAUNCHER 1 >/dev/null 2>&1
      printf "${GREEN}Launch request sent.${RESET}\n"
    else
      printf "${YELLOW}Launch command is unavailable on this device.${RESET}\n"
    fi
  else
    printf "${YELLOW}%s not detected (Android may restrict app visibility).${RESET}\n" "$game"
  fi
  finish_action "$game check"
}

game_menu() {
  while true; do
    printf '\033[2J\033[H'; draw_header
    printf "  1. FREE FIRE\n  2. FREE FIRE MAX\n  3. BACK\n"
    printf "${WHITE}------------------------------------------------${RESET}\n"
    read_tty "Select option [1-3]: "
    choice="$(printf '%s' "$REPLY" | tr -d '\r' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    case "$choice" in
      1) launch_game "com.dts.freefireth" "Free Fire" ;;
      2) launch_game "com.dts.freefiremax" "Free Fire MAX" ;;
      3) return ;;
      "") printf "${YELLOW}Please enter 1, 2, or 3.${RESET}\n"; sleep 1 ;;
      *) printf "${YELLOW}Invalid choice. Enter 1, 2, or 3 only.${RESET}\n"; sleep 1 ;;
    esac
  done
}

about_screen() {
  printf '\033[2J\033[H'; draw_header
  cat <<'ABOUT'
ABOUT MVP SENSI

ABOUT THE DEVELOPER

Real Name: Vaibhav Sharma
Known As: MVP444

MVP444 is focused on mobile technology, phone optimization, and gaming performance.

MVP SENSI is designed to help users manage device performance and enhance their mobile gaming experience through performance-focused tools.

MVP SENSI is a performance-focused project, not a hacking or malicious application.

DEVELOPED & MANAGED BY MVP444
ABOUT
  pause_enter
}

main_menu() {
  while true; do
    printf '\033[2J\033[H'
    show_logo
    draw_header
    printf "  1. PHONE BOOSTER\n"
    printf "  2. GAME BOOSTER\n"
    printf "  3. ABOUT MVP SENSI\n"
    printf "  4. EXIT\n"
    printf "${WHITE}------------------------------------------------${RESET}\n"
    read_tty "Select option [1-4]: "
    choice="$(printf '%s' "$REPLY" | tr -d '\r' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')"
    case "$choice" in
      1) phone_booster ;;
      2) game_menu ;;
      3) about_screen ;;
      4) printf "${GREEN}Thank you for using MVP SENSI.${RESET}\n"; exit 0 ;;
      "") printf "${YELLOW}Please enter 1, 2, 3, or 4.${RESET}\n"; sleep 1 ;;
      *) printf "${YELLOW}Invalid choice. Enter 1, 2, 3, or 4 only.${RESET}\n"; sleep 1 ;;
    esac
  done
}

mkdir -p "$APP_DIR"
printf '\033[2J\033[H'
printf "${RED}Starting MVP SENSI...${RESET}\n"
sleep 1
main_menu
