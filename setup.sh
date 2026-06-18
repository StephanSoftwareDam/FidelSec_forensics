#!/bin/bash


TOOLS=("wireshark" "fls" "guymager")
PACKAGES_APT=("wireshark" "sleuthkit" "guymager")
PACKAGES_DNF=("wireshark" "sleuthkit" "guymager")
PACKAGES_YUM=("wireshark" "sleuthkit" "guymager")

# Detect package manager
if command -v apt >/dev/null 2>&1; then
    PKG_MANAGER="apt"
    INSTALL_CMD="sudo apt update && sudo apt install -y"
    PACKAGES=("${PACKAGES_APT[@]}")
elif command -v dnf >/dev/null 2>&1; then
    PKG_MANAGER="dnf"
    INSTALL_CMD="sudo dnf install -y"
    PACKAGES=("${PACKAGES_DNF[@]}")
elif command -v yum >/dev/null 2>&1; then
    PKG_MANAGER="yum"
    INSTALL_CMD="sudo yum install -y"
    PACKAGES=("${PACKAGES_YUM[@]}")
else
    echo "No supported package manager found (apt, dnf, yum)."
    exit 1
fi

echo "Using package manager: $PKG_MANAGER"

i=0
for TOOL in "${TOOLS[@]}"; do
    if command -v "$TOOL" >/dev/null 2>&1; then
        echo "[OK] $TOOL is already installed."
    else
        echo "[MISSING] $TOOL not found. Installing ${PACKAGES[$i]}..."
        eval "$INSTALL_CMD ${PACKAGES[$i]}"

        if command -v "$TOOL" >/dev/null 2>&1; then
            echo "[SUCCESS] ${PACKAGES[$i]} installed successfully."
        else
            echo "[ERROR] Failed to install ${PACKAGES[$i]}."
        fi
    fi
    ((i++))
done

echo "Check complete."