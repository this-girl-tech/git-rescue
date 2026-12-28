git init -q --bare .git/practice-remote.git
git remote add origin "$PWD/.git/practice-remote.git"
git push -q -u origin main
echo "from Sarah" > sarah.js
git add .
git commit -qm "Sarah adds a file"
git push -q
git reset -q --hard HEAD~1
git update-ref refs/remotes/origin/main HEAD
echo "from you" > you.js
git add .
git commit -qm "You add a file"
