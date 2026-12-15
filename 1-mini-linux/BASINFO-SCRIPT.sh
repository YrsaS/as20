#!/bin/bash
#
# This is a script that prints information about your system
#
# Author:       Yrsa Svanström
# Last Update:  2026-12-15

# Made for the course Applied Script @ FSH
# Based on a template made by our teacher Alex

# Colour codes/variables
RED='\033[0;31m'
PINK='\033[0;95m'  
XX='\033[0m'


# Clean monitor and print banner
clear
printf '\033[95m'
cat <<'BANNER'
______  ___   _____ _____ _   _ ______ _____        _____ _____ ______ ___________ _____
| ___ \/ _ \ /  ___|_   _| \ | ||  ___|  _  |      /  ___/  __ \| ___ \_   _| ___ \_   _|
| |_/ / /_\ \\ `--.  | | |  \| || |_  | | | |______\ `--.| /  \/| |_/ / | | | |_/ / | |
| ___ \  _  | `--. \ | | | . ` ||  _| | | | |______|`--. \ |    |    /  | | |  __/  | |
| |_/ / | | |/\__/ /_| |_| |\  || |   \ \_/ /      /\__/ / \__/\| |\ \ _| |_| |     | |
\____/\_| |_/\____/ \___/\_| \_/\_|    \___/       \____/ \____/\_| \_|\___/\_|     \_/
BANNER
printf '\033[0m'                                                                                                                                                                                                                                                

echo -e "${PINK}YYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY"
echo "  This is a script that prints information about your system"
echo "  Run by: $USER on $HOSTNAME | Date: $(date '+%Y-%m-%d %H:%M:%S')"
echo "  System language and locale settings: $LANG "
echo -e "YYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY${XX}" 


# 1. SYSTEM, KERNEL & DISTRO
echo -e "\n${RED}[+] Operating System, Linux Kernel and Linux Distribution ${XX}"
uname -a
. /etc/os-release
echo -e "$ID"



# 2. HARDWARE
echo -e "\n${RED}[+] CPU and RAM ${XX}"
lscpu | grep "Model name" | sed 's/Model name:\s*/CPU: /'
free -h | awk '/^Mem:/ {print "RAM: " $3 " used out of " $2}'


# 4. NETWORK
echo -e "\n${RED}[+] IP-address, Default Gateway & MAC-address ${XX}"

ip -o -4 addr show scope global |
  awk '{split($4, a, "/"); print "IP: " a[1] " (" $2 ")"}'

ip -4 route show default |
  awk 'NR == 1 {print "Default Gateway: " $3}'

echo -e "\n${RED}[+] MAC Address${XX}"

ip -o link show |
  awk '$2 != "lo:" {gsub(":", "", $2); print "MAC: " $17 " (" $2 ")"}' 

echo -e "\n${RED}[+]Current Network Throughput (1-second average)${XX}"

get_network_bytes() {
  awk -F: '
    NR > 2 {
      iface = $1
      gsub(/^[[:space:]]+|[[:space:]]+$/, "", iface)

      if (iface != "lo") {
        data = $2
        sub(/^[[:space:]]+/, "", data)
        split(data, v, /[[:space:]]+/)
        rx += v[1]
        tx += v[9]
      }
    }
    END { printf "%.0f %.0f\n", rx, tx }
  ' /proc/net/dev
}

if [[ ! -r /proc/net/dev ]]; then
  echo "Cannot read /proc/net/dev; this requires Linux."
else
  read -r rx1 tx1 < <(get_network_bytes)
  sleep 1
  read -r rx2 tx2 < <(get_network_bytes)

  awk -v rx1="$rx1" -v rx2="$rx2" -v tx1="$tx1" -v tx2="$tx2" '
    BEGIN {
      printf "Download: %.2f Mbps\n", (rx2 - rx1) * 8 / 1000000
      printf "Upload:   %.2f Mbps\n", (tx2 - tx1) * 8 / 1000000
    }
  '
fi

echo -e "\n${RED}[+] Internet Bandwidth${XX}"

if ! command -v speedtest-cli >/dev/null 2>&1; then
  echo "speedtest-cli is not installed. Install it with: sudo apt install speedtest-cli"
else
  speedtest-cli
fi

# 6. Uptime
echo -e "\n${RED}[+] System Uptime${XX}"
uptime -p
