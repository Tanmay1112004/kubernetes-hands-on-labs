# Lab 06 — Labels and Namespaces

**Goal:** Organize and filter Kubernetes resources.

## Create a namespace

```bash
kubectl create namespace k8s-practice
kubectl get namespaces
```

## Create labeled Pods

```bash
kubectl run web-one --image=nginx -n k8s-practice --labels=app=web,tier=frontend
kubectl run web-two --image=nginx -n k8s-practice --labels=app=web,tier=frontend
kubectl run cache-one --image=redis -n k8s-practice --labels=app=cache,tier=backend
```

## Query labels

```bash
kubectl get pods -n k8s-practice --show-labels
kubectl get pods -n k8s-practice -l app=web
kubectl get pods -n k8s-practice -l tier=frontend
kubectl get pods -n k8s-practice -l 'app in (web,cache)'
```

## Cleanup

```bash
kubectl delete namespace k8s-practice
```

## Challenge

1. Why are namespaces useful?
2. Are namespaces the same as separate clusters?
3. What is the difference between a label and an annotation?
