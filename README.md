# Kubernetes GitOps Platform (ArgoCD + Helm)

This repository demonstrates a GitOps workflow using Kubernetes, ArgoCD, and Helm. It implements environment-based deployments using a declarative infrastructure approach.

## Architecture

- Kubernetes cluster (k3d / Docker Desktop / kind)
- ArgoCD for GitOps continuous delivery
- Helm for application packaging and templating
- NGINX application as example workload

## Repository Structure

```
k8s-gitops-platform/
│
├── argocd-apps/
│ ├── nginx-dev.yaml
│ └── nginx-prod.yaml
│
├── charts/
│ └── nginx-demo/
│   ├── Chart.yaml
│   ├── values.yaml
│   └── templates/
│     ├── deployment.yaml
│     ├── service.yaml
│     ├── ingress.yaml
│     ├── hpa.yaml
│     └── _helpers.tpl
│
├── environments/
│ ├── dev-values.yaml
│ └── prod-values.yaml
│
└── README.md
```

## Environments

### Development
- Namespace: `dev`
- Replicas: 1 → 2 (HPA enabled)
- Autoscaling: enabled
- Ingress: enabled

### Production
- Namespace: `prod`
- Replicas: 1 → 5 (HPA enabled)
- Autoscaling: enabled
- Ingress: enabled

## Workflow

1. Code is pushed to GitHub
2. ArgoCD detects repository changes
3. Helm renders Kubernetes manifests per environment
4. Kubernetes cluster reconciles desired state
5. Infrastructure continuously matches Git state

## Key Concepts Demonstrated

- GitOps with ArgoCD
- Infrastructure as Code using Helm
- Environment separation (dev/prod)
- Declarative Kubernetes deployments
- Horizontal Pod Autoscaling (HPA)
- Ingress-based traffic routing

## Required Tools

### Core
- Kubernetes cluster (k3d / kind / Docker Desktop)
- kubectl
- Helm
- ArgoCD

### Optional but recommended
- metrics-server (required for HPA)
- ingress controller (Traefik or ingress-nginx)

## Purpose

This project demonstrates practical DevOps and Cloud Engineering skills through a production-style GitOps workflow using modern Kubernetes tooling.