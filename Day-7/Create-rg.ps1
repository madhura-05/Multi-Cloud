
# Login to Azure
az login

# Select Azure Subscription
az account set --subscription "Azure subscription 1"

# Create Resource Group
az group create --name New-madhura-rg --location centralindia

# Display Resource Group Details
az group show --name New-madhura-rg --output table
