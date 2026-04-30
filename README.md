# GKE-demo
This repository demonstrates how to deploy a sample web application on Google Kubernetes Engine (GKE) Autopilot using Terraform modules.

The setup provisions:

A custom VPC and subnet

A GKE Autopilot cluster

A sample NGINX application

A public LoadBalancer service accessible from the browser

All infrastructure and application resources are managed using Terraform (Infrastructure as Code).

🧱 Architecture Overview
User Browser
     |
     v
GCP LoadBalancer (Service)
     |
     v
Kubernetes Pods (NGINX)
     |
     v
GKE Autopilot Cluster
     |
     v
Custom VPC & Subnet

🛠️ Technologies Used

Terraform ≥ 1.5

Google Cloud Platform (GCP)

GKE Autopilot

Kubernetes

Artifact Registry (optional for custom apps)

📂 Project Structure
.
├── main.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars
├── modules/
│   ├── network/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── gke-autopilot/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── app/
│       └── main.tf

🚀 Deployment Steps
1️⃣ Authenticate with GCP
gcloud auth login
gcloud config set project <PROJECT_ID>


Enable required APIs:

gcloud services enable container.googleapis.com compute.googleapis.com

2️⃣ Initialize Terraform
terraform init

3️⃣ Plan the infrastructure
terraform plan

4️⃣ Apply the configuration
terraform apply

5️⃣ Access the application

Fetch the service external IP:

kubectl get svc demo-service


Open the browser:

http://<EXTERNAL-IP>


You should see the NGINX welcome page.

Key Features of GKE Autopilot

No node management

Automatic scaling

Pod-based billing

Built-in security defaults

Production-ready Kubernetes setup

Cleanup (Important)

To avoid unnecessary billing:

terraform destroy
