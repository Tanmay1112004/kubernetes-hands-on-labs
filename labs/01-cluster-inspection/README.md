# Lab 01 — Cluster Inspection

**Goal:** Understand the cluster before deploying workloads.

## Commands

```bash
kubectl cluster-info
kubectl get nodes -o wide
kubectl describe nodes
kubectl get namespaces
kubectl get pods -A -o wide
kubectl get events -A --sort-by=.metadata.creationTimestamp
```

Inspect the system workloads:

```bash
kubectl get pods -n kube-system -o wide
kubectl get pods -n kube-flannel -o wide
```

> The Flannel namespace may differ if you installed another CNI. Check your actual installation.

## Verify

- All expected nodes show `Ready`.
- CoreDNS Pods are `Running`.
- CNI Pods are healthy on the nodes.
- You can identify the control-plane and worker nodes.

## Challenge

1. What is the Kubernetes version on each node?
2. Which node runs each CoreDNS Pod?
3. What is the difference between `kubectl get pods` and `kubectl get pods -A`?
4. What does `NotReady` mean?
