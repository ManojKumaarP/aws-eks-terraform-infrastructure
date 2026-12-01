# 🚀 AWS EKS Infrastructure with Terraform

Building a strong foundation for Kubernetes on AWS through Infrastructure as Code.

## 📌 Project Overview

This project provisions an Amazon EKS cluster using Terraform, with a focus on understanding AWS networking, IAM, infrastructure dependencies and Kubernetes workloads.

The goal was not just to create a Kubernetes cluster, but to understand the components working behind the scenes to make it operational.

## 🏗️ Architecture

![AWS EKS Architecture](docs/architecture/AWS-EKS-Terraform-Architecture-Diagram.png)

**Architecture highlights:**

* AWS Region: Mumbai (`ap-south-1`)
* Custom VPC across two Availability Zones.
* Two public and two private subnets.
* Internet Gateway and NAT Gateway.
* Amazon EKS managed control plane.
* Managed EC2 worker nodes.
* IAM roles and EKS access entries.
* NGINX workload exposed through NodePort.

## 🛠️ Technology Stack

| Technology | Purpose                        |
| :--------- | :----------------------------- |
| AWS VPC    | Network infrastructure         |
| Amazon EKS | Managed Kubernetes             |
| EC2        | Worker nodes                   |
| IAM        | Identity and access management |
| Terraform  | Infrastructure as Code         |
| AWS CLI    | AWS administration             |
| kubectl    | Kubernetes management          |
| NGINX      | Test workload                  |

## 📂 Project Structure

```text
eks-terraform/
│
├── README.md
├── main.tf
├── provider.tf
├── versions.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
│
├── modules/
│   ├── networking.tf
│   ├── iam.tf
│   ├── eks.tf
│   ├── node-groups.tf
│   ├── locals.tf
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
└── docs/
    ├── architecture/
    ├── screenshots/
    └── console-outputs/
```

## ⚙️ Deployment

**Prerequisites:**

* AWS CLI
* Terraform
* kubectl
* An AWS IAM identity with the required permissions

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Validate Configuration

```bash
terraform validate
```

### 3. Review Infrastructure Changes

```bash
terraform plan
```

### 4. Provision Infrastructure

```bash
terraform apply
```

### 5. Configure Kubernetes Access

```bash
aws eks update-kubeconfig \
  --region ap-south-1 \
  --name eks-terraform-cluster
```

## 🔍 Verification

**Verify worker nodes:**

```bash
kubectl get nodes -o wide
```

**Check workloads:**

```bash
kubectl get pods -A
```

**Check services:**

```bash
kubectl get svc -A
```

NGINX was deployed as a Kubernetes workload and exposed using a NodePort Service on port `30080`.

## 🧠 Key Learnings

During this implementation, I gained practical experience with:

* AWS networking and public/private subnet architecture.
* IAM roles, trust relationships and `iam:PassRole`.
* Terraform resource references and dependencies.
* EKS authentication and access entries.
* Kubernetes Pods, Services and NodePort networking.

One important takeaway: understanding why infrastructure components interact the way they do is more valuable than simply getting Terraform to apply successfully.

## ⚠️ Limitations

This is a foundational learning project, not a production-ready platform.

Areas requiring further improvement include:

* NAT Gateway high availability.
* EKS API endpoint access hardening.
* Terraform remote state and locking.
* Centralized monitoring and logging.
* Automated application delivery.

## 📸 Project Evidence

Terraform execution outputs, AWS Console screenshots and Kubernetes verification evidence are available under the [`docs/`](docs/) directory.

## 💡 Engineering Takeaway

A reliable Kubernetes platform starts with a strong foundation in networking, identity, compute and security.