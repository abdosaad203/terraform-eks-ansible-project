# 🚀 Terraform + Ansible EKS Deployment Project

## 📌 Overview

This project demonstrates how to provision and manage a complete AWS infrastructure using **Terraform**, and deploy applications to an **EKS Cluster** using **Ansible**.

---

## 🏗️ Architecture

* VPC with public subnets
* IAM (users, group, role, policy)
* EKS Cluster
* Node Group
* EC2 instance for cluster access
* Kubernetes Deployment (NGINX)
* Kubernetes Service (LoadBalancer)

---

## 📁 Project Structure

```
terraform-project-depi/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── providers.tf
│   └── modules/
│       ├── vpc/
│       ├── ec2/
│       ├── eks/
│       └── iam/
│
├── ansible/
│   ├── inventory
│   ├── playbook.yaml
│   ├── deployment.yaml
│   └── service.yaml
│
├── docs/
│   └── README.md
```

---

## ⚙️ Terraform Steps

### 1. Create IAM

* Created IAM group: `devops`
* Created users: `user1`, `user2`
* Created IAM role for EKS access
* Attached policy to group

---

### 2. Create VPC

* Created VPC
* Created 2 public subnets in different AZs
* Created route table and internet gateway

---

### 3. Create EKS Cluster

* Created EKS cluster
* Configured `authentication_mode = API_AND_CONFIG_MAP`
* Added IAM role to access entry

---

### 4. Create Node Group

* Created worker nodes
* Attached required policies:

  * AmazonEKSWorkerNodePolicy
  * AmazonEKS_CNI_Policy
  * AmazonEC2ContainerRegistryReadOnly

---

### 5. Create EC2 Instance

* EC2 used to access the cluster
* Attached IAM role to EC2

---

### 6. Outputs

* Output public IP of EC2 instance

---

## 🤖 Ansible Steps

### 1. Connect to EC2

* Used SSH with `.pem` key

---

### 2. Install Tools

* Installed AWS CLI
* Installed kubectl

---

### 3. Configure Cluster Access

* Ran:

```
aws eks update-kubeconfig --region us-east-1 --name my-eks-cluster
```

---

### 4. Deploy Application

* Created Kubernetes Deployment (NGINX)
* Created Kubernetes Service (LoadBalancer)

---

### 5. Apply using Ansible

* Copied YAML files to EC2
* Applied deployment and service using kubectl

---

## 🧪 Verification

Run:

```
kubectl get pods
kubectl get svc
```

Expected:

* Pods in Running state
* Service with External IP

---

## 🌍 Access Application

Open browser:

```
http://<EXTERNAL-IP>
```

You should see the NGINX welcome page.

---

## ⚠️ Challenges Faced

* Subnet must be in different AZs
* IAM role trust relationships
* EC2 free tier instance type issues
* SSH key permissions (chmod 400)
* kubectl not found
* AWS CLI not found in PATH
* EKS authentication issues

---

## �� Key Learnings

* Infrastructure as Code using Terraform
* Modular Terraform design
* IAM roles and policies
* EKS cluster setup and access
* Ansible automation
* Kubernetes deployment and service

---

## 🎯 Conclusion

This project demonstrates a full DevOps workflow:

Terraform → AWS Infrastructure → EKS → EC2 → Ansible → Kubernetes Deployment

---

## 👨‍💻 Author

* Abdelrahman Saad
