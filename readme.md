Assignment: AWS VPC Infrastructure with Public & Private EC2 (Using Infrastructure as Code)
Objective
Design and provision a secure AWS infrastructure using Infrastructure as Code principles. The architecture must include a custom VPC, public and private networking, controlled access using security groups, and EC2 instances deployed in appropriate subnets.

 

Project Scenario

You are working as a Cloud/DevOps Engineer for a startup. The company requires a secure AWS environment where:

•  Public-facing resources are accessible from the internet

        •  Internal resources remain private and accessible only through a bastion host

        •  SSH access is tightly controlled

        •  The entire infrastructure is reproducible and automated

You must design and deploy this architecture using Infrastructure as Code.

Project Requirements
AWS Configuration
       •  Use an AWS provider configuration with a specific region

       •  Use a named AWS profile instead of default credentials

Key Management
       •  Generate an SSH key pair programmatically

       •  Store the private key securely on the local system

       •  Register the public key in AWS for EC2 access

Networking Setup
       •  Create a custom VPC with a private IP range

       •  Create:
            - One public subnet

            - One private subnet

       •  Ensure:

            - Public subnet resources can access the internet

            - Private subnet resources cannot access the internet directly


Internet Connectivity
       •  Attach an Internet Gateway to the VPC

       •  Configure a route table that allows outbound internet access only for the public subnet

       •  Associate route tables correctly with subnets

Security Groups
       •  Create a public security group that:

             - Allows SSH access

             - Allows HTTP access

             - Allows outbound traffic

       •  Create a private security group that:

             - Allows SSH access only from the public security group

            - Allows outbound traffic

EC2 Deployment
       •  Launch:

             - One EC2 instance in the public subnet

             - One EC2 instance in the private subnet

             - One EC2 instance acting as a bastion host

       •  Use the generated SSH key for all instances

       •  Ensure:

            - Public and bastion instances receive public IPs

            - Private instance does not have a public IP

Outputs
       •  Display:

            - Public EC2 public IP

            - Private EC2 private IP

            - Bastion host public IP

            - Path to the generated SSH private key