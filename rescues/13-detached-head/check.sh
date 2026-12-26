[ "$(git log -1 --format=%s my-experiment 2>/dev/null)" = "Try an idea" ] && [ "$(git branch --show-current)" = my-experiment ]
