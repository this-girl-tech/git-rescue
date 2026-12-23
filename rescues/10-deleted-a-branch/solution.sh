id=$(git reflog --format="%h %gs" | grep "commit: Add search" | head -1 | cut -d" " -f1)
git branch feature/search "$id"
