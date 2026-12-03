cd "$HOME" || exit 1

if [ ! -e private.sh ]; then
    echo 'echo "Sensitive information"' > private.sh
fi

before=$(stat -c '%A (%a)' private.sh)
chmod 500 private.sh
after=$(stat -c '%A (%a)' private.sh)

ls -l private.sh
printf '%s | %s | private.sh | %s -> %s\n' \
    "$(date -Iseconds)" "$(id -un)" "$before" "$after" >> change_log.txt
