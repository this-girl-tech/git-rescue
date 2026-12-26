echo "two" > two.txt
git add .
git commit -qm "Second commit"
git switch -q --detach HEAD~1
echo "idea" > idea.js
git add .
git commit -qm "Try an idea"
