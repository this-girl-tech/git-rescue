echo "API_KEY=not-a-real-key" > .env
git add .
git commit -qm "Add config"
echo ".env" > .gitignore
git add .gitignore
git commit -qm "Ignore .env"
