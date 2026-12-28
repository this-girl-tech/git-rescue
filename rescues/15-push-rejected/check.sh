[ -f sarah.js ] && [ -f you.js ] && [ "$(git rev-parse HEAD)" = "$(git --git-dir=.git/practice-remote.git rev-parse main)" ]
