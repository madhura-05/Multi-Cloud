# Day-01: DevOps Tools and Installation

## 1. Git – Version Control System
-Git is a version control system used to track changes, manage projects, and collaborate with other developers.

### Git Commands

        Command                                        Purpose 
 `git --version`                    Checks the installed Git version. 
 `where.exe git`                    Finds the location of Git executable in Windows. 
 `winget search Git.Git`            Searches for Git packages in Winget. 
 `winget show --id Git.Git`         Displays Git package information. 
 `winget upgrade --id Git.Git -e`   Updates Git to the latest version. 
 `winget install --id Git.Git -e`   Installs Git. 

## 2. Winget – Windows Package Manager
-Winget is a command-line tool used to search, install, upgrade, and manage applications in Windows.

## 3. Python Installation
-Python is a programming language used for scripting, automation, and application development.

### Python Commands

        Command                                        Purpose 
 `winget search Python.Python`          Searches for Python packages. 
 `winget install Python.Python.3.15`    Installs the specified Python package, if available. 
 `python --version`                     Checks the installed Python version. 
 `pip --version`                        Checks the installed pip version. 
 `py --list`                            Lists installed Python versions. 

## 4. Microsoft Azure CLI
-Azure CLI is a command-line tool used to create, manage, and control Microsoft Azure resources.

### Installation Commands

        Command                                             Purpose 
 `winget search Microsoft.AzureCLI`             Searches for Azure CLI package. 
 `winget install --id Microsoft.AzureCLI -e`    Installs Azure CLI. 
 `az --version`                                 Checks the installed Azure CLI version. 

## 5. AWS CLI – Amazon Web Services
-AWS CLI (Amazon Web Services Command Line Interface) is a tool used to manage AWS services through commands.

### Installation Commands
            Command                             Purpose 
 `winget search Amazon.AWSCLI`              Searches for AWS CLI package. 
 `winget install --id Amazon.AWSCLI -e`     Installs AWS CLI. 
 `aws --version`                            Checks the installed AWS CLI version. 

## 6. GCP – Google Cloud Platform
-Google Cloud SDK provides command-line tools to interact with and manage Google Cloud services.

### Installation Commands
          Command                                   Purpose 
 `winget search Google.CloudSDK`            Searches for Google Cloud SDK package. 
 `winget install --id Google.CloudSDK -e`   Installs Google Cloud SDK. 
 `gcloud --version`                         Checks the installed Google Cloud SDK version. 

## Day-01 Learning Summary
1. Introduction to Git and Version Control.
2. Introduction to Winget (Windows Package Manager).
3. Installing and checking Python and pip.
4. Introduction to Microsoft Azure CLI.
5. Introduction to AWS CLI.
6. Introduction to Google Cloud SDK.
7. Practiced installation and version-checking commands using VS Code PowerShell.

