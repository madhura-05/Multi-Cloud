# Day-03: Microsoft Entra ID – Identity and Access Management

## 1. What is Microsoft Entra ID?
Microsoft Entra ID is a cloud-based Identity and Access Management (IAM) service provided by Microsoft.

- Microsoft Entra ID works like a digital security system for a company.
- It helps manage user identities and control access to company resources.

### It Manages:
- Who can log in?
- Which applications can a user access?
- What permissions does a user have?
- Who is allowed to access company resources?

### Example:
Suppose a company has 50 employees:

- 10 Developers
- 10 HR Employees
- 15 Sales Employees
- 15 Managers

The company uses Microsoft Entra ID to create employee accounts and control access to company applications.

For example:
- Developers can access development applications.
- HR employees can access HR applications.
- Sales employees can access sales applications.
- Managers can access authorized management applications.

**Important:** Microsoft Entra ID was previously called Azure Active Directory (Azure AD).

## 2. Why is Microsoft Entra ID Used?
 Feature                        Purpose 
------
 User Management            Create and manage employee accounts. 
 Authentication             Verify a user's identity during login. 
 Group Management           Organize employees into groups. 
 Authorization              Control what a user can access. 
 MFA                        Add extra security during login using multiple verification methods. 
 SSO                        Access multiple applications with one sign-in. 
 Access Control             Give or restrict permissions. 
 External Access            Allow clients and partners to access selected resources. 

### Real-World Example:
Developer joins a company:

1. Administrator creates their account in Microsoft Entra ID.
2. Administrator gives them access to required applications.
3. Developer uses their account to log in.
4. When the developer leaves the company, the administrator can disable their account.

## 3. Where is Microsoft Entra ID Used?

 Department                 Usage 
 HR Department          Employee onboarding and offboarding. 
 IT Department          Creating users and managing access. 
 Development Team       Accessing development tools. 
 Finance Department     Accessing finance applications. 
 Security Team          Managing authentication and security policies. 
 Management             Accessing authorized company applications. 

### Practical Example:
Imagine you work in XYZ Company as a Developer.

1. HR sends your employee details to the IT department.
2. IT creates your user account in Microsoft Entra ID.
3. IT adds you to the Developer group.
4. You receive access to approved development tools.
5. MFA is configured to protect your account.

---

## 4. What is a User in Microsoft Entra ID?
A user is a digital identity created for a person who needs to access an organization's resources.

- Every employee working in a company can have their own user account.
- Each user has their own login credentials and assigned permissions.

### Types of Users
 User Type          Meaning 
 1.Member             Internal user, usually a company employee. 
 2.Guest              External user invited to collaborate, such as a client or business partner. 

**Important:** A guest account is generally used when an outside person needs limited access to company resources.

## 5. Steps to Create a New User in Microsoft Entra ID
1. Open Microsoft Entra Admin Center.
2. Sign in with an administrator account.
3. Open Entra ID.
4. Click Users.
5. Click All Users.
6. Click New User.
7. Select Create New User.

### Fill in the User Details

 Field                              Purpose 
------
 User Principal Name (UPN)          User's login name, generally in email format. 
 Display Name                       Name displayed in the directory. 
 Password                           Initial login credential. 
 Account Enabled                    Select Yes to enable the account. 
 Job Title                          User's job position. 
 Department                         User's department name. 

### Final Steps
1. Click Next: Properties, if available.
2. Click Next: Assignments if you want to assign groups.
3. Review the details.
4. Click Create.

### Important Terms
- **UPN:** User Principal Name, used as the user's sign-in name.
- **Display Name:** Name displayed in the directory.
- **Password:** Initial login credential.

---

## 6. What is an External User?
-An external user is a person outside an organization who is given access to selected company resources.

### Simple Explanation:
- Suppose ABC Company works with an external website development agency.
- The agency developer needs access to a project application.
- Instead of creating a normal employee account for that person, the company can invite them as a guest.

### Steps to Invite an External User
1. Open Microsoft Entra Admin Center.
2. Go to Entra ID.
3. Click Users.
4. Click All Users.
5. Select New User.
6. Select Invite External User.

### Fill in the Details
 Field              Purpose 
------
 Email              External user's email address. 
 Display Name       External user's name. 
 Invite Message     Welcome message for the invited user. 

### Final Steps
1. Click Review + Invite.
2. Review the details.
3. Click Invite.

**Note:** The external user receives an invitation to access the organization's resources.

## 7. What is a Group in Microsoft Entra ID?
-A group is a collection of users, devices, or other supported identities that can be managed together.

### Simple Explanation:
-Instead of giving permissions to 20 employees individually, an administrator can create one group and add those 20 employees to it.
The administrator can then assign appropriate access to that group.

### Examples:
- Security Group
- Microsoft 365 Group

### Steps to Create a Group
1. Open Microsoft Entra Admin Center.
2. Open Entra ID.
3. Click Groups.
4. Click All Groups.
5. Click New Group.

### Fill in the Group Details
Field  Value            Purpose 
------
 Group Type             Security 
 Group Name             Developers 
 Group Description      Frontend and Backend Team 
 Membership Type        Assigned 

### What is Membership Type?
 Membership Type        Meaning 
------
 1.Assigned           Administrator manually adds or removes members. 
 2.Dynamic User       Members are automatically added or removed based on defined user attributes and rules. 

### Steps to Add Members While Creating a Group

1. Find the Members option.
2. Click No Members Selected or Add Members.
3. Search for the user.
4. Select the user.
5. Click Select.
6. Review the group details.
7. Click Create.

## 8. How to Add More Users to an Existing Group
### Example:
Suppose you already have a Developers group. Another developer joins the company, and you want to add that person to the existing group.

### Steps:
1. Open Microsoft Entra Admin Center.
2. Go to Entra ID.
3. Click Groups.
4. Click All Groups.
5. Search for the Developers group.
6. Open the Developers group.
7. Click Members.
8. Click + Add Members.
9. Search for the user.
10. Select the user.
11. Click Select.

The new user will be added to the Developers group.

## Day-03 Learning Summary
1. Introduction to Microsoft Entra ID.
2. Understanding Identity and Access Management (IAM).
3. Uses and features of Microsoft Entra ID.
4. Understanding Member and Guest users.
5. Creating a new user account.
6. Inviting external users.
7. Understanding groups and membership types.
8. Creating a Security Group.
9. Adding users to an existing group.