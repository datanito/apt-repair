#! /bin/bash
#Apt fixer
#Autor: Milad Sarraf
#Autor website: http://miladsarraf.ir
#Website: http://datanito.com
#Description: Solution for fix apt problems.
#github: http://github.com/miladsarraf
#License: GPL3
#All rights reserved
set -euo pipefail
echo "                   .-.________                 ________.-."
echo "              ----/ \_)_______)    Datanito   (_______(_/ \----"
echo "                 (    ()___)  Website:datanito.com  (___()   )"
echo "                      ()__)   Autor: Milad Sarraf    (__()"
echo "              ----\___()_)Autor Website:miladsarraf.ir(_()___/----"


if [[ $EUID -ne 0 ]]; then
	echo "This script must be run as root!" >&2
	exit 1
fi

# This script rewrites the apt sources to the Kali rolling repository.
# Refuse to run on other distributions unless explicitly forced with --force.
FORCE=0
if [[ "${1:-}" == "--force" ]]; then
	FORCE=1
fi
if [[ -r /etc/os-release ]]; then
	# shellcheck disable=SC1091
	. /etc/os-release
	if [[ "${ID:-}" != "kali" && $FORCE -ne 1 ]]; then
		echo "This script is meant for Kali Linux (detected ID=${ID:-unknown})." >&2
		echo "Re-run with --force if you really want the Kali repository on this system." >&2
		exit 1
	fi
fi

for cmd in curl gpg apt-get; do
	if ! command -v "$cmd" >/dev/null 2>&1; then
		echo "error: required command '$cmd' not found. Install it and re-run." >&2
		exit 1
	fi
done

SOURCES_LIST=/etc/apt/sources.list
if [[ -f $SOURCES_LIST ]]; then
	BACKUP="${SOURCES_LIST}.bak.$(date +%Y%m%d-%H%M%S)"
	cp "$SOURCES_LIST" "$BACKUP"
	echo "Backed up existing sources.list to $BACKUP"
fi

# Modern signed-by keyring (apt-key is deprecated and removed in new releases).
KEYRING=/usr/share/keyrings/kali-archive-keyring.gpg
curl -fsSL https://www.kali.org/archive-key.asc | gpg --dearmor -o "$KEYRING"

echo "deb [signed-by=$KEYRING] http://http.kali.org/kali kali-rolling main contrib non-free" > "$SOURCES_LIST"
chmod 644 "$SOURCES_LIST"

if apt-get update; then
	echo "Apt fixed successfully! GOODLUCK :)"
else
	echo "Failed! there is error[s] check above lines!" >&2
	exit 1
fi
