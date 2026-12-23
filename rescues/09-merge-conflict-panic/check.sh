[ ! -f .git/MERGE_HEAD ] && [ "$(cat color.txt)" = "green" ] && [ "$(git log -1 --format=%s)" = "Use green" ]
