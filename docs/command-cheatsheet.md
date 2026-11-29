# kubectl Command Cheatsheet

## Cluster and nodes

```bash
kubectl cluster-info
kubectl get nodes
kubectl get nodes -o wide
kubectl describe node <node-name>
kubectl get componentstatuses
```

`kubectl get componentstatuses` is deprecated in modern Kubernetes; prefer inspecting Pods in `kube-system` and cluster events.

## Pods

```bash
kubectl get pods
kubectl get pods -o wide
kubectl get pods -A
kubectl get pods -w
kubectl describe pod <pod-name>
kubectl logs <pod-name>
kubectl logs -f <pod-name>
kubectl exec -it <pod-name> -- sh
kubectl delete pod <pod-name>
```

## Deployments and ReplicaSets

```bash
kubectl get deployments
kubectl get rs
kubectl describe deployment <deployment-name>
kubectl scale deployment <deployment-name> --replicas=3
kubectl rollout status deployment/<deployment-name>
kubectl rollout history deployment/<deployment-name>
kubectl rollout undo deployment/<deployment-name>
```

## Services

```bash
kubectl get services
kubectl get svc
kubectl describe svc <service-name>
kubectl get endpoints
kubectl get endpointslices
```

## YAML and troubleshooting

```bash
kubectl apply -f <file.yaml>
kubectl get -f <file.yaml>
kubectl delete -f <file.yaml>
kubectl explain pod
kubectl explain deployment.spec
kubectl get events --sort-by=.metadata.creationTimestamp
kubectl get pods -o yaml
```

## Scheduling and filtering

```bash
kubectl get pods -o wide --sort-by=.spec.nodeName
kubectl get pods -o wide --field-selector spec.nodeName=<node-name>
kubectl get pods -l app=nginx
kubectl get pods -A
kubectl get pods -n <namespace>
```

## Context and namespace

```bash
kubectl config get-contexts
kubectl config current-context
kubectl get namespaces
kubectl create namespace <namespace>
kubectl config set-context --current --namespace=<namespace>
```

Use `kubectl config set-context` carefully: it changes the default namespace for subsequent commands in the current context.
