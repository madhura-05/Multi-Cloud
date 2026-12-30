
# Day 7 - Azure CLI, Resource Groups, Resource Locks &  Scripting

## 1. Introduction to Azure CLI
       - Azure CLI is a command-line tool used to create, manage, and monitor Azure resources using commands    instead of the Azure Portal.

### Benefits of Azure CLI
- Saves time by using commands instead of manual portal operations.
- Helps automate repetitive tasks.
- Supports scripting and Infrastructure as Code workflows.
- Makes resource management easier.
- Can be used in CI/CD pipelines.


## 2. Azure Login and Account Management

### Login to Azure
1) az login
    -Logs in to an Azure account using browser authentication.

2) az login --use-device-code
    -Logs in to Azure using a device code when normal browser authentication is not convenient.

### Login Using a Specific Tenant
3) az login --tenant <tenant-id>
    -Logs in to a specific Microsoft Entra ID tenant.

### Display Account Information
4) az account show
    -Displays details of the currently active Azure account and subscription.

### Display All Subscriptions
5) az account list --output table
    -Lists all Azure subscriptions accessible to the logged-in account in table format.

### Clear Cached Account Information
6) az account clear
    -Clears locally cached Azure account and subscription information.

### Disable Broker Authentication on Windows
7) az config set core.enable_broker_on_windows=false
    -Disables broker-based authentication on Windows to use another authentication flow.

### Get Tenant ID
8) az account show --query tenantId -o tsv
    -Displays only the Tenant ID of the currently active Azure account.

### Login Using the Tenant ID
9) az login --tenant <tenant-id>
    -Authenticates the user specifically against the selected tenant.

---

## 3. Azure Resource Group:

### What is a Resource Group?
A Resource Group is a logical container used to organize and manage related Azure resources.

Example:
A web application may have a virtual machine, storage account, and database. These resources can be organized inside one Resource Group.

### List Resource Groups
10) az group list
    -Displays all resource groups in the current subscription.

11) az group list --output table
    -Displays all resource groups in a readable table format.

### Create a Resource Group
12) az group create --name madhura-rg --location centralindia
    -Creates a Resource Group named madhura-rg in the Central India Azure region.

### Create a Resource Group with Tags
13) az group create --name madhura-rg --location centralindia --tags Owner=madhura Environment=Dev
    -Creates a Resource Group and adds tags to identify its owner and environment.

### Show Resource Group Details
14) az group show --name madhura-rg --output table
    -Displays details of the specified Resource Group in table format.

### Update Resource Group Tags
15) az group update --name madhura-rg --set tags.Department=IT
    -Adds or updates the Department tag of the existing Resource Group.

### Delete a Resource Group
16) az group delete --name madhura-rg --yes
    -Deletes the specified Resource Group and its contained resources.

## 4. Azure Resource Tags
### What are Tags?
    -Tags are key-value pairs used to organize, identify, and manage Azure resources.

Example:
--tags Owner=madhura Environment=Dev Department=IT

### Benefits of Tags
- Identify resource owners.
- Separate development and production resources.
- Track resources department-wise.
- Help in cost management and reporting.
- Improve resource organization.

## 5. Azure Resource Locks
### What is a Resource Lock?
    -A Resource Lock is used to protect Azure resources from accidental deletion or modification.

### Types of Resource Locks
        Lock Type	        Purpose
        1) ReadOnly	        Prevents modification and deletion of resources.
        2) CanNotDelete	    Prevents deletion but allows modification of resources.


### Create a Read-Only Lock
17) az lock create --name MyResourceLock --lock-type ReadOnly --resource-group madhura-rg
    -Creates a Read-Only lock on the specified Resource Group.

### Create a Delete Lock
18) az lock create --name MyResourceLock --lock-type CanNotDelete --resource-group madhura-rg
    -Creates a lock that prevents deletion but allows modifications.

### List Resource Locks
19) az lock list --resource-group madhura-rg --output table
    -Displays all locks applied to the specified Resource Group.

### Show Lock Details
20) az lock show --name MyResourceLock --resource-group madhura-rg
    -Displays details of the specified Resource Lock.

### Add a Note to an Existing Lock
21) az lock update --name MyResourceLock --resource-group madhura-rg --notes "This lock protects the resource group from accidental deletion."
    -Updates the existing Resource Lock with a note explaining its purpose.

### Delete a Resource Lock
22) az lock delete --name MyResourceLock --resource-group madhura-rg
    -Removes the specified Resource Lock.

### Important Point
A Resource Lock does not replace IAM or RBAC permissions.
It protects resources from accidental operations even when a user has permission to perform those operations.

## 6. Important Concepts
### Azure CLI
    -A command-line tool used to manage Azure resources.

### Tenant
    -Represents an organization in Microsoft Entra ID and its identity directory.

### Subscription
    -A container used to organize Azure resources, manage billing, and control access.

### Resource Group
    -A logical container for related Azure resources.

### Resource Lock
    -A protection mechanism that prevents accidental deletion or modification.

### Tags
    -Key-value pairs used to organize and identify resources.

### Infrastructure as Code (IaC)
Managing and creating cloud infrastructure using code or configuration files instead of manually creating resources through a portal.

## 7. Manual Creation vs Script Creation

***Manual Creation***	                                            ***Script Creation***
1.Resources are created through the Azure Portal.	        1.Resources are created using commands in a script.
2.Requires performing each step manually.	                2.Multiple steps can be automated.
3.Takes more time for repetitive tasks.	                    3.Saves time by automating repetitive tasks.
4.Difficult to repeat the same process consistently.	    4.Scripts can be reused whenever needed.
5.Suitable for learning and simple tasks.	                5.Suitable for automation and large environments.

### Why Use IaC?
    -We can create a Resource Group manually, but Infrastructure as Code helps us create the same infrastructure repeatedly, consistently, and automatically.


#### Automating Azure Resource Group Creation Using PowerShell Script

## 1. What is Automation?
Automation means performing tasks automatically using scripts instead of doing them manually.
In Azure, we can use PowerShell scripts and Azure CLI commands to create multiple resources automatically.

## 2. Objective
To create multiple Azure Resource Groups automatically using:

- Microsoft Azure
- Azure CLI
- PowerShell
- CSV file (Excel data)

Instead of creating each Resource Group manually, we store the details in a CSV file and use a PowerShell script to create them.

## 3. Tools Used

    Tool                       Purpose 
------
 Azure CLI          To communicate with Azure 
 PowerShell         To write and execute scripts 
 Excel              To prepare Resource Group details 
 CSV                To store data in a structured format 
 VS Code            To write and edit scripts 

## 4. Project Folder Structure


Day-7/
│
├── AzureCLI.md
├── Create-rg.ps1
├── Create-mul-rg.ps1
└── resource-groups.csv


## 5. Step 1: Create CSV File
First, create an Excel sheet with the following columns:

 ResourceGroupName      Location  Owner    Environment 
------------
 madhura-dev-rg     centralindia  madhura  development 
 madhura-prod-rg    centralindia  madhura  production 
 madhura-test-rg    centralindia  madhura  testing 

Save the Excel file as:
`resource-groups.csv`

**Why CSV?**
CSV stores data in rows and columns. PowerShell can easily import this data using `Import-Csv`.

## 6. Step 2: Create PowerShell Script

Create a file named:
`Create-mul-rg.ps1`

Write the following code:

powershell
# Day-07: Create Multiple Azure Resource Groups

# CSV File Path
$CsvPath = Join-Path $PSScriptRoot "resource-groups.csv"

# Check Azure Login
Write-Host "Checking Azure Login..."

az account show --output none

if ($LASTEXITCODE -ne 0) {
    Write-Host "Please login to Azure first."
    exit 1
}

# Import CSV Data
$ResourceGroups = Import-Csv -Path $CsvPath

# Create Multiple Resource Groups
foreach ($RG in $ResourceGroups) {

    Write-Host "Creating Resource Group: $($RG.ResourceGroupName)"

    az group create `
        --name $RG.ResourceGroupName `
        --location $RG.Location `
        --tags Owner=$RG.Owner Environment=$RG.Environment `
        --output table

    if ($LASTEXITCODE -eq 0) {
        Write-Host "Successfully created: $($RG.ResourceGroupName)"
    }
    else {
        Write-Host "Failed to create: $($RG.ResourceGroupName)"
    }
}

Write-Host "Resource Group creation process completed."


## 7. Understanding the PowerShell Script

 Code                       Command  Explanation 
------
 `$CsvPath`             Stores the path of the CSV file. 
 `$PSScriptRoot`        Gets the folder location where the script is saved. 
 `Write-Host`           Displays a message in PowerShell. 
 `az account show`      Checks the current Azure login. 
 `$LASTEXITCODE`        Stores the exit code of the last external command. 
 `if`                   Checks a condition. 
 `Import-Csv`           Imports data from a CSV file. 
 `$ResourceGroups`      Stores the imported CSV data. 
 `foreach`              Repeats the commands for each CSV row. 
 `$RG`                  Represents the current row of CSV data. 
 `az group create`      Creates an Azure Resource Group. 
 `--name`               Specifies the Resource Group name. 
 `--location`           Specifies the Azure region. 
 `--tags`               Adds tags to the Resource Group. 
 `--output table`       Displays the output in table format. 
 `exit 1`               Stops the script with an error exit code. 

## 8. Step 3: Execute the Script
First, open PowerShell in the Day-7 folder.

Run:
az login
**Explanation:** Logs in to the Azure account.

Check the current subscription:
az account show --output table
**Explanation:** Displays the currently selected Azure subscription.

Execute the PowerShell script:
.\Create-mul-rg.ps1
**Explanation:** Runs the PowerShell script that creates multiple Resource Groups.

## 9. Step 4: Verify Resource Groups

To check all Resource Groups:
az group list --output table

To check details of a particular Resource Group:
az group show --name madhura-dev-rg --output json

To check the tags:
az group show --name madhura-dev-rg --query tags --output json


## 10. Expected Output
Checking Azure Login...

Creating Resource Group: madhura-dev-rg
Successfully created: madhura-dev-rg

Creating Resource Group: madhura-prod-rg
Successfully created: madhura-prod-rg

Creating Resource Group: madhura-test-rg
Successfully created: madhura-test-rg

Resource Group creation process completed.

All three Resource Groups were successfully created in the `centralindia` region.

## 11. Advantages of Using Scripts
1. Saves time and effort.
2. Reduces manual work.
3. Creates multiple resources automatically.
4. Reduces human errors.
5. Makes resource creation repeatable.
6. Helps in Infrastructure as Code (IaC) practices.

## 12. What I Learned
- How to create and use CSV files.
- How to import CSV data into PowerShell.
- How to use variables and foreach loops.
- How to execute Azure CLI commands inside PowerShell.
- How to automate multiple Azure Resource Group creations.
- How to add Owner and Environment tags to Azure resources.
- How to verify created Resource Groups using Azure CLI.


