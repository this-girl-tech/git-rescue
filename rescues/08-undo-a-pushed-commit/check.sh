[ ! -f bug.js ] && git log --format=%s | grep -qx "Add bug" && [ "$(git rev-parse HEAD)" = "$(git --git-dir=.git/practice-remote.git rev-parse main)" ]
