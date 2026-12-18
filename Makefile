CLUSTER := kube-forge

.PHONY: up down status smoke

up:
	kind create cluster --config kind-config.yaml
	kubectl label node $(CLUSTER)-worker node-role.kubernetes.io/worker= --overwrite
	kubectl label node $(CLUSTER)-worker2 node-role.kubernetes.io/worker= --overwrite
	kubectl get nodes

down:
	kind delete cluster --name $(CLUSTER)

status:
	kubectl config current-context
	kubectl get nodes -o wide
	kubectl get pods -A

smoke:
	kubectl create deployment smoke --image=nginx --replicas=2
	kubectl rollout status deployment/smoke --timeout=120s
	kubectl get pods -l app=smoke -o wide
	kubectl delete deployment smoke