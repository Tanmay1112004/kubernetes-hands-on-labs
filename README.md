# Kubernetes Hands-on Labs

A practical, repeatable Kubernetes command-line practice repository. Use it to build confidence with `kubectl`, understand scheduling, deploy workloads, expose applications, troubleshoot failures, and revise interview scenarios.

> **Lab environment used:** kubeadm cluster with one control-plane node and two worker nodes, containerd, and Flannel CNI. The labs are not tied to specific node IP addresses or cloud credentials.

## Learning goals

By completing these labs, you will be able to:

- Inspect a Kubernetes cluster and its resources.
- Create, describe, inspect, and delete Pods with `kubectl`.
- Identify which node is running a Pod and understand scheduler decisions.
- Use Deployments and ReplicaSets to manage application replicas.
- Expose applications with Services.
- Work with labels, selectors, namespaces, ConfigMaps, and Secrets.
- Apply resource requests/limits and health probes.
- Perform rolling updates and rollbacks.
- Diagnose common Pod and scheduling problems.

## Repository structure

```text
kubernetes-hands-on-labs/
├── README.md
├── docs/
│   ├── command-cheatsheet.md
│   ├── troubleshooting.md
│   └── practice-tracker.md
├── labs/
│   ├── 01-cluster-inspection/
│   ├── 02-pods/
│   ├── 03-scheduling/
│   ├── 04-deployments/
│   ├── 05-services/
│   ├── 06-labels-namespaces/
│   ├── 07-configmaps-secrets/
│   ├── 08-resources-probes/
│   └── 09-updates-rollbacks/
└── scripts/
    ├── show-cluster-state.sh
    └── cleanup-practice.sh
```

## Prerequisites

- A working Kubernetes cluster.
- `kubectl` configured on the machine where you run the commands.
- At least one schedulable worker node.
- A container image registry reachable by your nodes (Docker Hub images are used in these examples).

Check the cluster before starting:

```bash
kubectl cluster-info
kubectl get nodes -o wide
kubectl get pods -A
```

All nodes should be `Ready` before beginning workload labs. Run `kubectl` from the control-plane host if that is where your kubeconfig is configured. Do not run `kubeadm init` again on an existing cluster.

## How to use this repository

1. Read one lab's `README.md`.
2. Type each command yourself rather than blindly pasting the whole file.
3. Run the verification commands and compare your output.
4. Answer the challenge questions in your own notes.
5. Save important outputs or screenshots in your own `evidence/` folder (do not commit credentials, tokens, kubeconfig files, or private keys).
6. Mark the lab complete in `docs/practice-tracker.md`.
7. Revisit the troubleshooting lab without looking at the answers first.

## Lab sequence

| Lab | Topic | Main skills |
|---|---|---|
| 01 | Cluster inspection | nodes, namespaces, system Pods, events |
| 02 | Pods | run, get, describe, logs, exec, delete |
| 03 | Scheduling | node placement, selectors, taints, tolerations |
| 04 | Deployments | replicas, scaling, rollout status |
| 05 | Services | ClusterIP, NodePort, service discovery |
| 06 | Labels and namespaces | selectors, isolation, filtering |
| 07 | ConfigMaps and Secrets | configuration injection |
| 08 | Resources and probes | requests, limits, liveness/readiness |
| 09 | Updates and rollbacks | image updates, history, undo |

## Important safety notes

- These are learning manifests. Review them before applying them to any shared or production cluster.
- The `cleanup-practice.sh` script deletes only resources in the `k8s-practice` namespace. Read it before running.
- Never commit `~/.kube/config`, `admin.conf`, cloud credentials, SSH private keys, join tokens, or real Secret values.
- Kubernetes Secrets are base64-encoded by default; base64 is **not encryption**.
- A `NodePort` service can expose a port on every node. Use it only in a lab and ensure cloud firewall/security-group rules are not unnecessarily open.
- Cloud resources may incur charges. Delete cloud infrastructure when the lab is finished.

## Quick start: your first Pod

```bash
kubectl run mypod --image=nginx
kubectl get pods -o wide
kubectl describe pod mypod
kubectl logs mypod
kubectl exec -it mypod -- sh
# Inside the container:
nginx -v
exit
kubectl delete pod mypod
```

The `NODE` column in `kubectl get pods -o wide` shows where the Pod was scheduled. Kubernetes chooses an eligible node; it does not promise equal distribution across workers.

## Suggested Git workflow

```bash
git init
git add .
git commit -m "Add Kubernetes hands-on practice labs"
git branch -M main
git remote add origin https://github.com/<your-username>/kubernetes-hands-on-labs.git
git push -u origin main
```

Replace `<your-username>` with your GitHub username. Create an empty repository on GitHub first, then run these commands from this project directory.
