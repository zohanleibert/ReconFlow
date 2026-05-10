#!/bin/bash

# =========================
# ReconFlow
# Automated Recon Workflow
# =========================

target=$1

if [ -z "$target" ]; then
    echo "[!] Usage: ./reconflow.sh target.com"
    exit 1
fi

# Colors
GREEN="\033[1;32m"
BLUE="\033[1;34m"
RED="\033[1;31m"
NC="\033[0m"

# Output folder
mkdir -p output/$target

echo -e "${BLUE}[+] Starting ReconFlow for: $target${NC}"

# =========================
# Subdomain Enumeration
# =========================

echo -e "${GREEN}[+] Running subfinder...${NC}"

subfinder -d $target -silent > output/$target/subdomains.txt

echo -e "${GREEN}[+] Subdomains saved:${NC} output/$target/subdomains.txt"

# =========================
# Live Host Detection
# =========================

echo -e "${GREEN}[+] Running httpx...${NC}"

cat output/$target/subdomains.txt | httpx -silent > output/$target/alive.txt

echo -e "${GREEN}[+] Alive hosts saved:${NC} output/$target/alive.txt"

# =========================
# Crawling
# =========================

echo -e "${GREEN}[+] Running katana...${NC}"

katana -list output/$target/alive.txt -silent > output/$target/urls.txt

echo -e "${GREEN}[+] URLs saved:${NC} output/$target/urls.txt"

# =========================
# Done
# =========================

echo -e "${BLUE}[+] ReconFlow completed successfully.${NC}"
