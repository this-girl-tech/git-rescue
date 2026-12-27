id=$(git fsck --no-reflogs --unreachable 2>/dev/null | awk '$2=="commit"{print $3}' | while read -r c; do git log -1 --format="%H %s" "$c"; done | grep "On main: new idea" | cut -d" " -f1)
git stash apply -q "$id"
