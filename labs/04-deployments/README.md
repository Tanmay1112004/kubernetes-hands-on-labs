# Lab 04 — Deployments and ReplicaSets

**Goal:** Manage replicated Pods declaratively.

## Create a Deployment

```bash
kubectl apply -f nginx-deployment.yaml
kubectl get deployments
kubectl get rs
kubectl get pods -o wide
kubectl rollout status deployment/nginx-lab
```

## Scale

```bash
kubectl scale deployment nginx-lab --replicas=4
kubectl get deployment nginx-lab
kubectl get pods -o wide
```

## Inspect

```bash
kubectl describe deployment nginx-lab
kubectl get rs -o wide
```

## Cleanup

```bash
kubectl delete -f nginx-deployment.yaml
```

## Challenge

1. Delete one Pod managed by the Deployment. What happens?
2. Scale replicas from four to two. Which Pods are removed?
3. Explain the relationship between Deployment, ReplicaSet, and Pod.
