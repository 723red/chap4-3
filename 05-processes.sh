matches=$(LC_ALL=C ps -ef c | awk '
    NR == 1 { start = index($0, "CMD"); next }
    { print $2, substr($0, start) }
' | grep '[s]sh')

if [ -n "$matches" ]; then
    echo "PID and process name"
    printf '%s\n' "$matches"

    echo "only PID output"
    printf '%s\n' "$matches" | awk '{print $1}'
else
    echo "no process including ssh."
fi
