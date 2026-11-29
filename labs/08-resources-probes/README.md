# Lab 08 — Resource Requests, Limits, and Probes

**Goal:** Set container resource boundaries and application health checks.

## Apply

```bash
kubectl apply -f nginx-resources-probes.yaml
kubectl get pod nginx-health -o wide
kubectl describe pod nginx-health
kubectl get pod nginx-health -o yaml
```

## Observe

```bash
kubectl get pod nginx-health
kubectl describe pod nginx-health
kubectl get events --sort-by=.metadata.creationTimestamp
```

Readiness determines whether a Pod should receive Service traffic. Liveness can cause a container restart when the check repeatedly fails. Requests influence scheduling; limits constrain resource usage.

## Cleanup

```bash
kubectl delete -f nginx-resources-probes.yaml
```

## Challenge

1. What is the difference between a request and a limit?
2. What happens when a container exceeds its memory limit?
3. How is readiness different from liveness?
