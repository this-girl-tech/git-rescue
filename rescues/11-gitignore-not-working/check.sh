[ -f .env ] && ! git cat-file -e HEAD:.env 2>/dev/null
