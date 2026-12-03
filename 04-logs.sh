cd "$HOME" || exit 1

mkdir -p logs/old_logs
touch logs/app.log logs/error.log logs/old_logs/app_old.log

find . -type f -name '*.log'
printf 'log file count: '
find . -type f -name '*.log' -printf '1\n' | wc -l
