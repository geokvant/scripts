
#!/bin/sh

set -e

# Read OpenWrt firmware information
. /etc/openwrt_release

VERSION="$DISTRIB_RELEASE"
TARGET="$DISTRIB_TARGET"

# Build repository URL
BASE_URL="https://2grey.github.io/awg-openwrt"
KEY_URL="$BASE_URL/keys/awg-openwrt-feed.pem"
FEED_URL="$BASE_URL/$VERSION/$TARGET/packages.adb"

echo "=================================="
echo " OpenWrt: $VERSION"
echo " Target:  $TARGET"
echo "=================================="
echo "Repository: $FEED_URL"

# Check required information
if [ -z "$VERSION" ] || [ -z "$TARGET" ]; then
    echo "Error: Unable to detect firmware version or target!"
    exit 1
fi

# Add repository signing key
mkdir -p /etc/apk/keys

wget -O /etc/apk/keys/awg-2Grey-openwrt-feed.pem "$KEY_URL"

# Add repository if it does not exist
mkdir -p /etc/apk/repositories.d

REPO_FILE="/etc/apk/repositories.d/customfeeds.list"

touch "$REPO_FILE"

if ! grep -Fxq "$FEED_URL" "$REPO_FILE"; then
    echo "$FEED_URL" >> "$REPO_FILE"
    echo "Repository added."
else
    echo "Repository already exists."
fi

# Update package lists
apk update

# Install AmneziaWG
apk add amneziawg-tools kmod-amneziawg luci-proto-amneziawg

# Restart network service
service network restart

echo "=================================="
echo " AmneziaWG installation completed!"
echo "=================================="
