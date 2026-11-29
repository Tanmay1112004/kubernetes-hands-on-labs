# Lab 03 — Pod Scheduling

**Goal:** Understand how the scheduler selects eligible nodes.

## Observe normal scheduling

```bash
kubectl run schedule-a --image=nginx
kubectl run schedule-b --image=nginx
kubectl run schedule-c --image=nginx
kubectl get pods -o wide
```

Do not expect an even split. The scheduler considers resource availability, constraints, and other scheduling factors.

## Pin a Pod using nodeSelector

First label a worker (run from your kubectl terminal):

```bash
kubectl label node <worker-node-name> practice-node=blue
kubectl get nodes --show-labels
```

Apply the manifest:

```bash
kubectl apply -f node-selector-pod.yaml
kubectl get pod node-selector-demo -o wide
kubectl describe pod node-selector-demo
```

The Pod should be scheduled onto a node with `practice-node=blue`.

## Cleanup

```bash
kubectl delete -f node-selector-pod.yaml
kubectl label node <worker-node-name> practice-node-
```

Only remove the label if you created it for this lab.

## Challenge

1. What happens if the selector matches no node?
2. How is `nodeSelector` different from node affinity?
3. Why should normal application workloads usually not be scheduled on the control-plane node?
