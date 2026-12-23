[ "$(git log -1 --format=%s main)" = "First commit" ] && [ "$(git log -1 --format=%s feature/login 2>/dev/null)" = "Add login page" ]
