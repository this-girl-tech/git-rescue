[ "$(git log -1 --format=%s bugfix)" = "Fix crash" ] && [ "$(git log -1 --format=%s main)" = "First commit" ]
