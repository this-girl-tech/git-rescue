git switch -q -c feature/search
echo "search" > search.js
git add .
git commit -qm "Add search"
git switch -q main
git branch -qD feature/search
