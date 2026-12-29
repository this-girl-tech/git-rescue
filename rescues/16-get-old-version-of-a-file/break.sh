echo "good version" > app.js
git add .
git commit -qm "Good app"
echo "readme" > readme.txt
echo "worse" > app.js
git add .
git commit -qm "Change app"
echo "even worse" > app.js
git commit -qam "Change app again"
