# Day-05: Git and GitHub

## 1. What is Git?

-Git is a Distributed Version Control System (DVCS) used to track changes in files and source code.

**Why do we use Git?**

- Version control.
- Track code changes.
- Collaborate with developers.
- Recover previous code.
- Maintain project history.

## 2. What is GitHub?

-GitHub is a cloud-based platform used to store, manage and share Git repositories online.

**Why do we use GitHub?**

- Store projects online.
- Share code with developers.
- Collaborate with teams.
- Backup project code.

## 3. Difference Between Git and GitHub

## Git GitHub

Version control system. Online hosting platform.
Installed on a computer. Accessed through a website.
Tracks file changes. Hosts Git repositories.
Works locally. Supports remote collaboration.
Uses Git commands. Provides repository management.

## 4. Git Installation and Configuration

### Check Git Version

git --version

### Configure Username

git config --global user.name "Your Name"

### Configure Email

git config --global user.email "your-email@gmail.com"

### Verify Configuration

git config --global --list

**Note:** Git username and email configuration are normally done once per computer.

## 5. What is a GitHub Repository?

A repository is a storage location containing project files and their version history.

### Steps to Create a GitHub Repository

1. Open GitHub and sign in.
2. Click the + icon.
3. Select New Repository.
4. Enter the repository name.
5. Select Public or Private.
6. Click Create Repository.

## 6. Connect VS Code to GitHub

### Open Project Folder

cd path-to-your-project

### Initialize Git

git init

### Set Main Branch

git branch -M main

### Connect GitHub Repository

git remote add origin https://github.com/YOUR-USERNAME/MultiCloud-DevOPS.git

### Verify Remote Connection

git remote -v

## 7. Add, Commit and Push

### Stage Project Files

git add .

### Commit Project Files

git commit -m "Initial project upload"

### Push Project to GitHub

git push -u origin main

**Note:** The `-u` option establishes upstream tracking for future pushes.

## 8. Important Git Commands

## Command Purpose

`git status` Checks current repository status.
`git add .` Stages all non-ignored changes.
`git add filename` Stages a specific file.
`git commit -m "message"` Saves staged changes in Git history.
`git push origin main` Uploads commits to GitHub.
`git pull origin main` Fetches and integrates remote changes.
`git remote -v` Displays remote repository URLs.
`git branch` Displays local branches.
`git branch -M main` Renames the current branch to main.
`git log --oneline` Displays short commit history.
`git diff` Displays unstaged changes.
`git diff --cached` Displays staged changes.
`git diff --cached --stat` Shows staged change summary.
`git clone URL` Downloads a remote repository.
`git config --global --list` Displays global Git settings.

## 9. What is .gitignore?

`.gitignore` is a special configuration file that tells Git which files and folders should normally be ignored.

**Examples:**

text
.env
\*.log
.vscode/
node_modules/

**Important:** Never upload passwords, API keys or other sensitive information to GitHub.

## 10. Folder and File Management

### Create a Folder

New-Item -ItemType Directory -Force -Path "Day-05\Learn"

### Create a File

New-Item -ItemType File -Force -Path "Day-05\Learn\Day-05-Notes.md"

### Create Multiple Folders Using Array and Foreach

$folders = @(
"Day-01\Learn",
"Day-02\Learn",
"Day-03\Learn"
)

foreach ($folder in $folders) {
New-Item -ItemType Directory -Force -Path $folder
}

## 11. What is README.md?

README.md is a documentation file used to explain a project, its purpose and instructions.

### Important Commands

## Command Purpose

`Set-Content README.md "# MultiCloud-DevOPS"` Creates or replaces file content.
`Add-Content README.md "Project Details"` Adds content at the end of a file.
`Get-Content README.md` Displays file content.

## 12. Important Git Workflow

Whenever you make changes to your project, use these commands:

git status
git add .
git commit -m "Your commit message"
git push origin main

## 13. Complete Project Workflow

1. Create the project folder.
2. Create a GitHub repository.
3. Initialize Git using `git init`.
4. Set the main branch.
5. Create day-wise folders and files.
6. Create README.md and .gitignore.
7. Connect the local repository to GitHub.
8. Stage project files.
9. Commit the changes.
10. Push the project to GitHub.
11. Verify uploaded files on GitHub.

## Day-05 Learning Summary

- Introduction to Git and GitHub.
- Difference between Git and GitHub.
- Git installation and configuration.
- Creating GitHub repositories.
- Connecting VS Code with GitHub.
- Add, Commit and Push operations.
- Important Git commands.
- Understanding .gitignore and README.md.
- folder and file management.
- Complete Git and GitHub workflow.
