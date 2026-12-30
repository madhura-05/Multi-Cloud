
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

