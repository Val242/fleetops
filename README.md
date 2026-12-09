# FleetOps 🚚

**Fleet Management and Delivery Coordination Platform**

FleetOps is a fleet management and delivery coordination platform designed to manage vehicles, drivers, deliveries, and delivery tracking.

Beyond its application functionality, FleetOps is an engineering project focused on applying modern DevOps practices, Kubernetes orchestration, infrastructure as code, and automated CI/CD pipelines to a practical backend application.

The project follows a **modular monolith architecture** built with NestJS and is designed to run across different Kubernetes environments, including Minikube, Kops-managed clusters, and Amazon EKS.

---

## Project Objectives

FleetOps aims to demonstrate the complete lifecycle of a cloud-native application, from backend development to automated deployment and infrastructure management.

Key objectives:

- Build a modular backend application using NestJS.
- Design and implement RESTful APIs for fleet and delivery management.
- Containerize the application using Docker.
- Deploy and manage workloads using Kubernetes.
- Package and manage Kubernetes deployments with Helm.
- Build automated CI/CD pipelines using Jenkins.
- Provision cloud infrastructure using Terraform.
- Experiment with Kubernetes cluster provisioning and management using Kops.
- Deploy the application to Amazon EKS.
- Implement application monitoring, logging, and operational practices.

## Technology Stack

| Category                      | Technology         |
| ----------------------------- | ------------------ |
| Backend                       | NestJS, TypeScript |
| Database                      | PostgreSQL         |
| ORM                           | Prisma             |
| Containerization              | Docker             |
| Container Orchestration       | Kubernetes         |
| Local Kubernetes              | Minikube           |
| Kubernetes Cluster Management | Kops               |
| Kubernetes Package Management | Helm               |
| CI/CD                         | Jenkins            |
| Container Registry            | Amazon ECR         |
| Cloud Infrastructure          | AWS                |
| Infrastructure as Code        | Terraform          |
| Managed Kubernetes            | Amazon EKS         |
| Monitoring                    | AWS CloudWatch     |

## Architecture

FleetOps follows a modular monolith architecture.

The backend is implemented as a single NestJS application containing logically separated business modules. These modules share the same application runtime and database rather than operating as independently deployed microservices.

The application is containerized and deployed to Kubernetes using Helm.

Terraform manages cloud infrastructure, while Jenkins automates the build, test, image publishing, and deployment lifecycle.

### High-Level Deployment Architecture

```text
                 Developer
                     |
                     v
                GitHub Repo
                     |
                     v
               Jenkins CI/CD
                     |
          +----------+----------+
          |          |          |
          v          v          v
       Build       Tests     Quality Checks
          |
          v
       Docker Image
          |
          v
       Amazon ECR
          |
          v
       Helm Deployment
          |
          v
       Kubernetes Cluster
          |
     +----+----------------+
     |         |           |
     v         v           v
 Minikube     Kops        EKS
     |         |           |
     +---------+-----------+
               |
               v
       FleetOps Application
               |
               v
           PostgreSQL
```

_The Kubernetes environments are alternative deployment targets, not necessarily components of one deployment._

## Kubernetes Environments

FleetOps will use different Kubernetes environments depending on the development and infrastructure experiment.

| Environment | Purpose                                                                                  |
| ----------- | ---------------------------------------------------------------------------------------- |
| Minikube    | Local Kubernetes development and testing                                                 |
| Kops        | Provisioning and managing Kubernetes clusters on AWS, including EC2-based infrastructure |
| Amazon EKS  | Managed Kubernetes deployment on AWS                                                     |

Helm will be used to package, configure, install, upgrade, and roll back FleetOps deployments across these environments.

## Application Modules

The backend is organized around the following business capabilities:

| Module         | Responsibility                                 |
| -------------- | ---------------------------------------------- |
| Authentication | User authentication and access control         |
| Users          | User account management                        |
| Vehicles       | Fleet and vehicle management                   |
| Drivers        | Driver profiles and availability               |
| Deliveries     | Delivery creation and lifecycle management     |
| Tracking       | Delivery location updates and tracking history |
| Notifications  | Delivery notifications and user preferences    |

## DevOps Implementation

FleetOps is developed incrementally, with each phase introducing a new aspect of the application delivery and operational lifecycle.

### 1. Backend Development

- Develop REST APIs using NestJS.
- Implement modular business functionality.
- Integrate PostgreSQL using Prisma.
- Implement authentication and authorization.
- Add request validation and automated tests.

### 2. Containerization

- Build optimized Docker images.
- Configure application environments.
- Manage application configuration and secrets.
- Run the application and its database locally using Docker Compose.

### 3. Kubernetes Deployment

- Set up Minikube for local development.
- Experiment with Kops-managed Kubernetes clusters on AWS.
- Deploy the FleetOps application.
- Configure Deployments, Services, Ingress, ConfigMaps, and Secrets.
- Configure health probes and resource requests and limits.
- Implement horizontal scaling and persistent storage where needed.

### 4. Helm

- Package FleetOps Kubernetes resources into a Helm chart.
- Manage environment-specific configuration.
- Deploy and upgrade application releases.
- Practice release history, rollback, and configuration management.
- Reuse the same chart across supported Kubernetes environments.

### 5. CI/CD with Jenkins

Automate the application delivery process:

- Source code checkout.
- Dependency installation.
- Build and automated testing.
- Code quality and security checks.
- Docker image creation.
- Image publishing to Amazon ECR.
- Helm-based Kubernetes deployment.
- Deployment verification.

### 6. AWS Infrastructure with Terraform

Provision and manage the cloud infrastructure required to operate FleetOps:

- AWS networking and VPC.
- IAM roles and policies.
- Amazon ECR.
- Amazon EKS.
- Kubernetes worker capacity.
- Supporting cloud resources.

The Terraform configuration attaches a dedicated IAM role to the kOps management
EC2 instance through an instance profile. It is separate from permissions used
by Kubernetes worker nodes. Its custom policy follows the current
[official kOps AWS prerequisites](https://kops.sigs.k8s.io/getting_started/aws/)
and limits regional operations to the configured AWS region. S3 access is
limited to buckets beginning with `fleetops-kops-`; use that prefix for the
kOps state and discovery stores. Terraform creates a private Route 53 hosted
zone named `cluster.k8s.local` in the AWS default VPC and scopes the kOps
management role's DNS write access to that zone. This lab zone is not publicly
delegated and will not resolve outside the associated VPC. The default VPC must
exist in the configured AWS region.

Retrieve the zone name and ID with:

```bash
terraform -chdir=infra output -raw kops_dns_zone_name
terraform -chdir=infra output -raw kops_dns_zone_id
```

Use the zone name as the kOps cluster name only with a kOps DNS mode/version
that supports the lab's private `k8s.local` setup. For production, use a
registered and delegated domain and follow the current kOps DNS requirements.

After applying Terraform and connecting to the management instance, verify
instance-profile credentials with:

```bash
aws sts get-caller-identity
```

The returned ARN should identify the `fleetops-kops-management` assumed role.

Terraform also creates a versioned, encrypted S3 bucket for kOps state. Read its
state-store URI with:

```bash
terraform -chdir=infra output -raw kops_state_store
```

Use that value when initializing or connecting to a kOps cluster:

```bash
export KOPS_STATE_STORE="$(terraform -chdir=infra output -raw kops_state_store)"
kops create cluster --state="$KOPS_STATE_STORE" ...
```

### 7. Monitoring and Operations

- Integrate AWS CloudWatch for application and infrastructure visibility.
- Monitor application health and resource utilization.
- Investigate failed deployments and unhealthy workloads.
- Practice Kubernetes troubleshooting, scaling, and recovery.
- Document operational procedures.

## Repository Structure

```text
fleetops/
│
├── apps/
│   └── fleetops-api/
│
├── infrastructure/
│   ├── terraform/
│   └── helm/
│       └── fleetops/
│
├── ci-cd/
│   ├── Jenkinsfile
│   └── scripts/
│
├── docker/
│   └── docker-compose.yml
│
├── monitoring/
│   ├── cloudwatch/
│   └── alerts/
│
├── docs/
│   ├── architecture/
│   ├── api/
│   ├── deployment/
│   ├── kubernetes/
│   └── operations/
│
├── scripts/
│
└── README.md
```

## Getting Started

### Prerequisites

Ensure the following tools are installed:

- Node.js
- npm
- NestJS CLI
- Docker
- PostgreSQL
- Git

### Clone the Repository

```bash
git clone https://github.com/Val242/FleetOps.git
cd FleetOps
```

### Navigate to the API

```bash
cd apps/fleetops-api
```

### Install Dependencies

```bash
npm install
```

### Configure Environment Variables

Create a `.env` file using the example configuration:

```env
PORT=3000
DATABASE_URL="postgresql://username:password@localhost:5432/fleetops"
```

### Run the Application

```bash
npm run start:dev
```

The API will be available at:

```text
http://localhost:3000
```

_Note: Database migrations and the complete application configuration will be added as backend development progresses._

## Engineering Focus

FleetOps is intended to provide practical experience with:

- Containerization and image management.
- Kubernetes workload orchestration.
- Kubernetes cluster provisioning and management.
- Helm-based application deployment.
- Automated CI/CD pipelines.
- Infrastructure provisioning with Terraform.
- AWS cloud infrastructure and managed Kubernetes.
- Application deployment strategies and rollback.
- Troubleshooting and operational reliability.

## Project Status

**Under active development.**

FleetOps is being developed incrementally, starting with the backend application before progressing into containerization, Kubernetes, CI/CD automation, and cloud deployment.

## Author

**Ebong Valentine**

Software Engineer | Backend Engineering | Cloud & DevOps

- Portfolio: https://ebong-valentine.vercel.app
- GitHub: https://github.com/Val242
- LinkedIn: https://linkedin.com/in/ebong-valentine-2b1157322/

---

_FleetOps — Building, deploying, and operating reliable cloud-native applications._
