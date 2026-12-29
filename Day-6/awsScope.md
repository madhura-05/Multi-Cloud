# Amazon Web Services (AWS)
1) AWS Scope:
AWS provides ways to organize accounts and manage access to resources.

Main hierarchy:

                AWS Organization
                      ↓
             Organizational Unit (OU)
                      ↓
            AWS Account(member account)
                      ↓
                  Resources

1. AWS Organization: 
            Manages multiple AWS accounts.
2. Organizational Unit (OU): 
            Groups accounts based on departments or requirements.
3. AWS Account: 
            Provides a separate environment to manage AWS services.
4. Resources: 
            Actual cloud services like EC2, S3, and RDS.


2) Example:
A company can create separate AWS accounts for development, testing, and production to manage resources independently.