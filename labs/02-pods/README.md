# Lab 02 — Pod Operations

**Goal:** Create and inspect standalone Pods using imperative commands.

## Create Pods

```bash
kubectl run mypod --image=nginx
kubectl run mypod2 --image=nginx
kubectl run mypod3 --image=nginx
kubectl get pods
kubectl get pods -o wide
```

The `NODE` column tells you which node hosts each Pod.

## Inspect and access

```bash
kubectl describe pod mypod
kubectl logs mypod
kubectl exec -it mypod -- sh
```

Inside the container:

```sh
nginx -v
hostname
exit
```

## Filter by node

Replace `<worker-node-name>` with the exact name shown by `kubectl get nodes`.

```bash
kubectl get pods -o wide --field-selector spec.nodeName=<worker-node-name>
```

## Delete

```bash
kubectl delete pod mypod mypod2 mypod3
kubectl get pods
```

## Challenge

1. Create five Nginx Pods with unique names.
2. Record the node for each Pod.
3. Explain why two or more Pods may land on the same worker.
4. Delete one Pod and observe what happens. Does a standalone Pod get recreated?
