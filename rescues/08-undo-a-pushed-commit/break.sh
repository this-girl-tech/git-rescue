git init -q --bare .git/practice-remote.git
git remote add origin "$PWD/.git/practice-remote.git"
git push -q -u origin main
echo "bug" > bug.js
git add .
git commit -qm "Add bug"
git push -q
