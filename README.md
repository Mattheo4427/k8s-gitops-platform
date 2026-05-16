# Kubernetes GitOps Platform (ArgoCD + Kustomize)

This repository demonstrates a GitOps workflow using Kubernetes, ArgoCD, and Kustomize. It implements environment-based deployments using a declarative infrastructure approach.

## Architecture

- Kubernetes cluster (k3d / local)
- ArgoCD for GitOps continuous deployment
- Kustomize for configuration management
- NGINX application as example workload

## Repository Structure

```
k8s-gitops-platform/
├── argocd-apps/
│   ├── nginx-dev.yaml
│   └── nginx-prod.yaml
│
├── demo-nginx-yaml/
│   ├── base/
│   │   ├── deployment.yaml
│   │   ├── service.yaml
│   │   ├── ingress.yaml
│   │   └── kustomization.yaml
│   │
│   ├── overlays/
│   │   ├── dev/
│   │   │   └── kustomization.yaml
│   │   │
│   │   └── prod/
│   │       └── kustomization.yaml
│
└── README.md
```

## Environments

### Development
- Namespace: dev
- Replicas: 1

### Production
- Namespace: prod
- Replicas: 3

## Workflow

1. Changes are pushed to GitHub
2. ArgoCD detects changes in the repository
3. Kubernetes state is automatically reconciled
4. Cluster continuously matches the Git desired state

## Key Concepts Demonstrated

- GitOps with ArgoCD
- Infrastructure as Code
- Environment separation (dev/prod)
- Kustomize-based configuration layering
- Declarative Kubernetes deployments

## Future Improvements

- Helm-based deployment support
- CI pipeline with GitHub Actions
- Ingress controller configuration
- Monitoring stack (Prometheus, Grafana)
- TLS with cert-manager

## Purpose

This project demonstrates practical DevOps and Cloud Engineering skills with a production-style GitOps workflo