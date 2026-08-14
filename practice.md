Yes. You can create a clean `README.md` for students and upload it directly to GitHub.

# Terraform AWS IAM & EKS Roles 

## 🎯 Objective

you will use **Terraform** to create and manage AWS IAM resources.

You will practice:

* Creating an IAM User
* Attaching an IAM Policy to a User
* Creating an EKS Cluster IAM Role
* Attaching policies to the EKS Cluster Role
* Creating an EKS Node IAM Role
* Attaching policies to the Node Role
* Using Terraform variables
* Using `terraform.tfvars`
* Running Terraform commands
* Verifying resources in AWS

---

## ⏱️ Time Plan

| Time      | Task                                     |
| --------- | ---------------------------------------- |
| 0–10 min  | Terraform project setup                  |
| 10–20 min | IAM User + Policy                        |
| 20–35 min | EKS Cluster Role + Policy                |
| 35–50 min | EKS Node Role + Policies                 |
| 50–60 min | `.tfvars`, Plan, Apply, Verify & Destroy |

---

# 📁 Project Structure

Create the following structure:

```text
terraform-iam-practice/
│
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── iam-user.tf
├── eks-cluster-role.tf
├── eks-node-role.tf
└── outputs.tf
```

---

# 1️⃣ Terraform Provider Setup

Create `provider.tf`.

Configure the AWS provider.

### Requirement

Do **not** hard-code the AWS region.

The region must come from a Terraform variable.

Example:

```hcl
provider "aws" {
  region = var.aws_region
}
```

---

# 2️⃣ Create IAM User

Create an IAM user using Terraform.

### Variable

In `variables.tf`, create:

```hcl
variable "iam_user_name" {
  type = string
}
```

In `terraform.tfvars`:

```hcl
iam_user_name = "student-terraform-user"
```

Create the IAM user:

```hcl
resource "aws_iam_user" "student" {
  # Write your code here
}
```

### Requirement

The IAM username must come from:

```hcl
var.iam_user_name
```

---

# 3️⃣ Attach Policy to IAM User

Attach an AWS-managed policy to the IAM user.

Use:

```text
AmazonS3ReadOnlyAccess
```

Create:

```hcl
resource "aws_iam_user_policy_attachment" "student_s3_readonly" {
  # Write your code here
}
```

### Requirement

Do not hard-code the policy ARN inside the resource.

Create a variable:

```hcl
variable "iam_user_policy_arn" {
  type = string
}
```

And configure it in `terraform.tfvars`:

```hcl
iam_user_policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
```

---

# 4️⃣ Create EKS Cluster IAM Role

Create an IAM role for the EKS cluster.

The role must allow the EKS service to assume it.

The trusted service should be:

```text
eks.amazonaws.com
```

Create:

```hcl
resource "aws_iam_role" "eks_cluster_role" {
  name = var.eks_cluster_role_name

  assume_role_policy = jsonencode({
    # Write the trust policy here
  })
}
```

### Requirement

Create the role with a proper AWS IAM trust policy.

---

# 5️⃣ Attach EKS Cluster Policy

Attach:

```text
AmazonEKSClusterPolicy
```

to the EKS cluster role.

Create:

```hcl
resource "aws_iam_role_policy_attachment" "eks_cluster_policy" {
  # Write your code here
}
```

---

# 6️⃣ Create EKS Node IAM Role

Create an IAM role for EKS worker nodes.

The trusted service should be:

```text
ec2.amazonaws.com
```

Create:

```hcl
resource "aws_iam_role" "eks_node_role" {
  name = var.eks_node_role_name

  assume_role_policy = jsonencode({
    # Write the trust policy here
  })
}
```

---

# 7️⃣ Attach Node Policies

Attach the required policies to the EKS Node Role.

The expected policies are:

### Policy 1

```text
AmazonEKSWorkerNodePolicy
```

### Policy 2

```text
AmazonEC2ContainerRegistryPullOnly
```

### Policy 3

```text
AmazonEKS_CNI_Policy
```

Create separate Terraform policy attachment resources.

Example:

```hcl
resource "aws_iam_role_policy_attachment" "eks_worker_node_policy" {
  # Write your code here
}
```

Repeat for the remaining policies.

---

# 8️⃣ Terraform Variables

Create `variables.tf`.

You should have variables for:

```text
aws_region
iam_user_name
iam_user_policy_arn
eks_cluster_role_name
eks_node_role_name
```

Example:

```hcl
variable "aws_region" {
  type = string
}

variable "iam_user_name" {
  type = string
}

variable "iam_user_policy_arn" {
  type = string
}

variable "eks_cluster_role_name" {
  type = string
}

variable "eks_node_role_name" {
  type = string
}
```

---

# 9️⃣ Use terraform.tfvars

Create:

```text
terraform.tfvars
```

Example:

```hcl
aws_region            = "ap-south-1"
iam_user_name         = "student-terraform-user"
iam_user_policy_arn   = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
eks_cluster_role_name = "student-eks-cluster-role"
eks_node_role_name    = "student-eks-node-role"
```

### Important

Do not hard-code these values inside your Terraform resources.

Use variables:

```hcl
var.aws_region
var.iam_user_name
var.eks_cluster_role_name
var.eks_node_role_name
```

---

# 🔟 Outputs

Create `outputs.tf`.

Create outputs for:

* IAM User name
* EKS Cluster Role name
* EKS Node Role name

Example:

```hcl
output "iam_user_name" {
  value = aws_iam_user.student.name
}
```

Create similar outputs for the two IAM roles.

---

# 1️⃣1️⃣ Run Terraform

Initialize Terraform:

```bash
terraform init
```

Format the Terraform code:

```bash
terraform fmt
```

Validate the configuration:

```bash
terraform validate
```

Create an execution plan:

```bash
terraform plan
```

Apply the configuration:

```bash
terraform apply
```

Type:

```text
yes
```

when Terraform asks for confirmation.

---

# 1️⃣2️⃣ Verify in AWS

After `terraform apply`, verify the following resources in AWS IAM.

### IAM User

```text
student-terraform-user
```

### EKS Cluster Role

```text
student-eks-cluster-role
```

### EKS Node Role

```text
student-eks-node-role
```

Check that the expected policies are attached to each resource.

---

# 1️⃣3️⃣ Destroy Resources

After completing the exercise, destroy the resources:

```bash
terraform destroy
```

Confirm with:

```text
yes
```

---

# ✅ Student Checklist

Before submitting your work, make sure you can check everything below:

* [ ] Terraform project created
* [ ] AWS provider configured
* [ ] IAM User created
* [ ] Policy attached to IAM User
* [ ] EKS Cluster IAM Role created
* [ ] EKS Cluster Policy attached
* [ ] EKS Node IAM Role created
* [ ] EKS Worker Node Policy attached
* [ ] ECR Pull Policy attached
* [ ] EKS CNI Policy attached
* [ ] Variables created
* [ ] `terraform.tfvars` created
* [ ] Outputs created
* [ ] `terraform fmt` successful
* [ ] `terraform validate` successful
* [ ] `terraform plan` successful
* [ ] `terraform apply` successful
* [ ] Resources verified in AWS
* [ ] `terraform destroy` successful

---

# ⭐ Bonus Challenge

If you finish before 1 hour, try the following:

* [ ] Add an `environment` variable
* [ ] Use the environment in IAM role names
* [ ] Add descriptions to variables
* [ ] Add tags where supported
* [ ] Improve the Terraform file structure
* [ ] Add more useful outputs
* [ ] Create a `README.md` explaining your solution
* [ ] Try using Terraform `locals`

---

# 🎓 Expected Architecture

```text
                         Terraform
                             |
          +------------------+------------------+
          |                  |                  |
          v                  v                  v
      IAM User        EKS Cluster Role      EKS Node Role
          |                  |                  |
          v                  v                  v
   S3 ReadOnly        EKS Cluster Policy   Worker Node Policy
                                           ECR Pull Policy
                                           EKS CNI Policy
```

---

# 📌 Submission

Your Terraform project should contain:

```text
terraform-iam-practice/
│
├── provider.tf
├── variables.tf
├── terraform.tfvars
├── iam-user.tf
├── eks-cluster-role.tf
├── eks-node-role.tf
├── outputs.tf
└── README.md
```

### Final requirement

Your Terraform configuration must successfully execute:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy
```

**Do not commit AWS credentials, access keys, secret keys, or other sensitive information to GitHub.**
