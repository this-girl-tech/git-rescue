git cat-file -e HEAD:style.css 2>/dev/null && [ "$(git rev-list --count HEAD)" = 2 ]
