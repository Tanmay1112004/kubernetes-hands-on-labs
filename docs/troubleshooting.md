# Kubernetes Troubleshooting Notes

Use this sequence rather than guessing.

## 1. Pod is Pending

```bash
kubectl describe pod <pod-name>
kubectl get events --sort-by=.metadata.creationTimestamp
kubectl get nodes
```

Look for:
- Insufficient CPU or memory.
- Node selector or affinity rules that match no nodes.
- Untolerated taints.
- Unavailable PVCs.

## 2. Pod is ImagePullBackOff / ErrImagePull

```bash
kubectl describe pod <pod-name>
```

Check the image name/tag, registry access, image pull secrets, and network connectivity.

## 3. Pod is CrashLoopBackOff

```bash
kubectl logs <pod-name>
kubectl logs <pod-name> --previous
kubectl describe pod <pod-name>
```

Check application errors, command/arguments, environment variables, mounted files, and probe configuration.

## 4. Pod is Running but application is unreachable

```bash
kubectl get pods -o wide
kubectl get svc
kubectl describe svc <service-name>
kubectl get endpointslices
kubectl describe pod <pod-name>
```

Check Service selectors against Pod labels, targetPort/containerPort, readiness, and network policies.

## 5. Node is NotReady

```bash
kubectl describe node <node-name>
kubectl get pods -A -o wide
kubectl get events -A --sort-by=.metadata.creationTimestamp
```

For kubeadm clusters, also inspect the CNI plugin Pods and node runtime on the affected host. Do not reset or reinitialize the cluster as a first troubleshooting step.
