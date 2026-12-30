# Day-04: Azure Subscription, Activity Log, IAM, Tags and Resource Groups

## 1. What is an Azure Subscription?
-An Azure Subscription is a logical container used to create, manage and pay for Microsoft Azure cloud resources.

**Uses:**
- Create and manage Azure resources.
- Manage billing and spending.
- Control access using permissions.
- Monitor resource usage.

### Important Subscription Details

 Field                  Description 
------
 Subscription Name      Name of the subscription. 
 Subscription ID        Unique ID of the subscription. 
 Directory              Associated Microsoft Entra tenant. 
 Status                 Current subscription status. 
 My Role                Your assigned Azure role. 

### What is Contributor?
-Contributor is an Azure RBAC role that allows users to create and manage resources but does not allow them to assign roles.

## 2. What is Azure Activity Log?
-Azure Activity Log records activities performed at the subscription level.

**It helps us identify:**
- Who performed an activity?
- What activity was performed?
- When did it happen?
- Whether the operation succeeded or failed.

**Uses:**
- Monitor subscription activities.
- Track resource creation and deletion.
- Investigate failed operations.
- Troubleshoot issues.

### Steps to Open Activity Log
1. Open Azure Portal.
2. Search for Subscriptions.
3. Open your subscription.
4. Click Activity Log.
5. Explore the available activity records.

## 3. What is Access Control (IAM)?
-IAM stands for Identity and Access Management.
Access Control (IAM) is used to manage who can access Azure resources and what actions they can perform.

**Uses:**
- Give permissions to users.
- Restrict unauthorized access.
- Manage user roles.
- Protect cloud resources.

## 4. What is Azure RBAC?
-RBAC stands for Role-Based Access Control.
It is used to manage permissions for Azure resources through role assignments.

### Important Azure RBAC Roles

 Role                           Permissions 
------
 Owner                      Full access, including assigning roles. 
 Contributor                Create and manage resources but cannot assign roles. 
 Reader                     View resources but cannot make changes. 
 User Access Administrator  Manage user access and role assignments. 

### Steps to Open IAM
1. Open Azure Portal.
2. Search for Subscriptions.
3. Open your subscription.
4. Click Access Control (IAM).
5. Open Role Assignments.
6. Check assigned users and their roles.

### How to Give a User Access
1. Open Access Control (IAM).
2. Click Add → Add Role Assignment.
3. Select the required role (e.g., Reader).
4. Click Next.
5. Select User, group or service principal.
6. Search and select the user.
7. Review and assign.

**Important:** Microsoft Entra ID manages identities, while Azure RBAC controls access to Azure resources.

## 5. What are Tags in Microsoft Azure?
-Tags are key-value pairs used to organize and identify Azure resources.

**Example:**

 Key            Value 
------
 Department     Development 
 Environment    Testing 
 Owner          Madhura 
 Project        Website 

**Uses:**
- Identify resources.
- Organize resources by department.
- Track ownership.
- Support cost analysis.

### Steps to Add Tags
1. Open Azure Portal.
2. Open your Subscription.
3. Click Tags.
4. Enter Tag Name (Key).
5. Enter Tag Value (Value).
6. Click Save.

## 6. What is a Resource Group in Azure?
-A Resource Group is a logical container used to organize and manage related Azure resources.

**Example:**
A website project may require:
- Virtual Machine
- Storage Account
- Virtual Network
- Database

We can keep these related resources inside one Resource Group.

**Uses:**
- Organize related resources.
- Manage multiple resources together.
- Control access.
- Apply tags and policies.
- Manage resource lifecycle.

**Important:** Deleting a Resource Group also deletes the resources contained within it.

### Steps to Create a Resource Group
1. Open Azure Portal.
2. Search for Resource Groups.
3. Click Create.
4. Select your Subscription.
5. Enter Resource Group Name.
6. Select a Region.
7. Click Review + Create.
8. Click Create.

**Important Terms:**

 Term                   Meaning 
------
 Resource Group Name    Name used to identify the group. 
 Subscription           Subscription under which the group is created. 
 Region                 Location where Resource Group metadata is stored. 
 Overview               Displays Resource Group details and resources. 

**Note:** Resources inside a Resource Group can be created in different regions.

## 7. Difference Between Microsoft Entra ID and Azure RBAC
 Microsoft Entra ID             Azure RBAC 
------
 Manages identities.            Manages resource permissions. 
 Handles authentication.        Handles authorization. 
 Creates and manages users.     Assigns access roles. 
 Manages groups.                Controls what users can do with resources. 

## 8. Important Interview Questions
**Q1. What is an Azure Subscription?**
-An Azure Subscription is a logical container used to manage Azure resources, billing and access.

**Q2. What is Azure Activity Log?**
-It records subscription-level activities and helps administrators monitor changes and troubleshoot issues.

**Q3. What is IAM?**
-IAM manages who can access Azure resources and what actions they can perform.

**Q4. What is Azure RBAC?**
-Azure RBAC manages permissions through role assignments.

**Q5. Difference between Owner and Contributor?**
-Owner can manage resources and assign access, while Contributor can manage resources but cannot assign Azure RBAC roles.

**Q6. What are Azure Tags?**
-Tags are key-value pairs used to organize and identify Azure resources.

**Q7. What is a Resource Group?**
-A Resource Group is a logical container used to organize and manage related Azure resources.

## 9. Day-04 Practical Learning
1. Exploring Azure Subscription 1.
2. Checking Azure Activity Log.
3. Exploring Access Control (IAM).
4. Understanding Azure RBAC roles.
5. Adding Tags to a Subscription.
6. Creating a Resource Group.

## Day-04 Learning Summary
- Azure Subscription and its purpose.
- Azure Activity Log.
- IAM and Azure RBAC.
- Important Azure RBAC roles.
- Tags and their uses.
- Resource Groups and their creation.