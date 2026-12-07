#!/bin/bash
# Practical 9: GitHub remote repository and synchronisation
# Prerequisite: create an EMPTY repo "github-sync-demo" on github.com first.
# Replace YOUR_USERNAME. Use a Personal Access Token as the password over HTTPS.
USER_NAME="YOUR_USERNAME"

mkdir ~/github-sync-demo && cd ~/github-sync-demo
git init
echo "# GitHub Synchronization Lab" > README.md
echo "console.log('Sync complete!');" > index.js
git add .
git commit -m "feat: Initial project setup"
git branch -M main
git remote add origin https://github.com/$USER_NAME/github-sync-demo.git
git remote -v
git push -u origin main

cd ~
git clone https://github.com/$USER_NAME/github-sync-demo.git cloned_project
cd ~/cloned_project
git log --oneline
echo "New line added from secondary environment." >> README.md
git add README.md
git commit -m "docs: Update README from secondary workspace"
git push

cd ~/github-sync-demo
git fetch origin
git pull origin main
cat README.md
git log --oneline
