# Three-Tier Application Deployment on AWS EKS

A production-grade three-tier web application deployed on AWS Elastic Kubernetes Service (EKS), fully provisioned using Infrastructure as Code.

## Architecture
```
Internet → AWS Load Balancer → React Frontend (Tier 1)
                             → Node.js API (Tier 2)
                             → MongoDB (Tier 3)
```

## Tech Stack

- **Cloud:** AWS (EKS, ECR, VPC, IAM, S3)
- **IaC:** Terraform
- **Containers:** Docker
- **Orchestration:** Kubernetes
- **Package Manager:** Helm
- **Monitoring:** Grafana + Prometheus
- **Database:** MongoDB
- **Backend:** Node.js
- **Frontend:** React

## What Was Built

- Provisioned full AWS infrastructure using Terraform (VPC, subnets, NAT gateway, IAM roles, EKS cluster)
- Containerised React frontend and Node.js backend using Docker with multi-platform builds (linux/amd64)
- Pushed images to private AWS ECR repositories
- Deployed all three tiers to EKS using Kubernetes manifests
- Configured AWS Load Balancer Controller for internet-facing traffic
- Set up Cluster Autoscaler for automatic node scaling
- Deployed Grafana + Prometheus monitoring stack via Helm
- Customised entire deployment for eu-west-2 (London) region

## Prerequisites

- AWS CLI v2
- Terraform >= 1.0
- kubectl
- Helm
- Docker

## Deployment

### 1. Provision Infrastructure
```bash
cd terraform
terraform init
terraform apply
```

### 2. Connect to Cluster
```bash
aws eks update-kubeconfig --name my-eks-cluster --region eu-west-2
```

### 3. Build & Push Docker Images
```bash
# Frontend
cd app/frontend
docker buildx build --platform linux/amd64 -t workshop-frontend:v1 .
docker tag workshop-frontend:v1 <account-id>.dkr.ecr.eu-west-2.amazonaws.com/workshop-frontend:v1
docker push <account-id>.dkr.ecr.eu-west-2.amazonaws.com/workshop-frontend:v1

# Backend
cd app/backend
docker buildx build --platform linux/amd64 -t workshop-backend:v1 .
docker tag workshop-backend:v1 <account-id>.dkr.ecr.eu-west-2.amazonaws.com/workshop-backend:v1
docker push <account-id>.dkr.ecr.eu-west-2.amazonaws.com/workshop-backend:v1
```

### 4. Deploy to Kubernetes
```bash
cd k8s_manifests
kubectl apply -f mongo/secrets.yaml
kubectl apply -f mongo/deploy.yaml
kubectl apply -f mongo/service.yaml
kubectl apply -f backend-deployment.yaml
kubectl apply -f backend-service.yaml
kubectl apply -f frontend-deployment.yaml
kubectl apply -f frontend-service.yaml
kubectl apply -f full_stack_lb.yaml
```

### 5. Deploy Monitoring
```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
kubectl create namespace monitoring
helm install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring \
  --set grafana.adminPassword=prom-operator
```

## Monitoring

Access Grafana dashboard:
```bash
kubectl port-forward svc/monitoring-grafana 3000:80 -n monitoring
```
Open http://localhost:3000 (admin / prom-operator) and import dashboard ID: 1860

## Tear Down
```bash
cd terraform
terraform destroy
```
