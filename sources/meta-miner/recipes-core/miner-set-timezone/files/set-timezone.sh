if ! RESPONSE=$(curl --fail --silent --show-error --connect-timeout 3 --max-time 8 \
    "http://ip-api.com/json/?fields=timezone"); then
    echo "Failed to fetch timezone" >&2
    exit 1
fi

TIMEZONE=$(printf '%s\n' "$RESPONSE" | sed -n 's/^{"timezone":"\([^"]*\)"}$/\1/p')
if [ -z "$TIMEZONE" ] || ! timedatectl set-timezone "$TIMEZONE"; then
    echo "Failed to set timezone" >&2
    exit 1
fi

echo "Timezone successfully set to $TIMEZONE"
