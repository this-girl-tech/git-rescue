echo "v1" > app.js
git add .
git commit -qm "Add app"
echo "v2 with new idea" > app.js
git stash push -q -m "new idea"
git stash drop -q
