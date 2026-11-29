# Lab 09 — Rolling Updates and Rollbacks

**Goal:** Update an application and recover from a bad image rollout.

## Deploy

```bash
kubectl apply -f nginx-deployment.yaml
kubectl rollout status deployment/nginx-rollout-lab
kubectl get pods
```

## Update image

```bash
kubectl set image deployment/nginx-rollout-lab nginx=nginx:1.27
kubectl rollout status deployment/nginx-rollout-lab
kubectl rollout history deployment/nginx-rollout-lab
```

## Roll back

```bash
kubectl rollout undo deployment/nginx-rollout-lab
kubectl rollout status deployment/nginx-rollout-lab
kubectl describe deployment nginx-rollout-lab
```

## Cleanup

```bash
kubectl delete -f nginx-deployment.yaml
```

## Challenge

1. What is a rolling update?
2. How do you inspect rollout history?
3. What is the difference between scaling and rolling out a new image?
