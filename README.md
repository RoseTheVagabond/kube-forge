# kube forge

>This is a short project meant to refresh knowlegde about kubernetes and play around with its "kind" version (*Kubernetes in Docker*).

It's built step by step and will cover topics as: kubernetes cluster, Helm, Terraform, CI/CD and observability.

## Status
- [X] Local 3-node cluster in kind (control plane and two worker nodes)
- [ ] Sample python app and on cluster side: deployment, service and ingress
- [ ] Helm chart
- [ ] Terraform for deployment on Azure
- [ ] CI/CD in GitHub Actions
- [ ] Observability (Prometheus/Grafana)

## Quick start

`make up` - create the cluster<br>
`make smoke` - deploy and check a test workload<br>
`make down` - delete everything

# Design notes

1. control-plane and two worker nodes, so scheduling across nodes happens
2. port 8080 on the host machine maps to control plane's port 80, so it's ready for Ingress
3. configuration defined in kind-config.yaml, so it can be easily recreated