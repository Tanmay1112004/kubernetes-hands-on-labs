# Lab 07 — ConfigMaps and Secrets

**Goal:** Inject configuration into a container without baking it into the image.

## ConfigMap

```bash
kubectl create configmap app-settings --from-literal=APP_MODE=practice
kubectl get configmap app-settings -o yaml
kubectl apply -f configmap-pod.yaml
kubectl exec config-demo -- printenv APP_MODE
```

## Secret

This example uses a dummy value for practice only:

```bash
kubectl create secret generic demo-secret --from-literal=DEMO_PASSWORD=not-a-real-password
kubectl apply -f secret-pod.yaml
kubectl exec secret-demo -- printenv DEMO_PASSWORD
```

Do not use real credentials in shell history, Git commits, screenshots, or public repositories. Kubernetes Secret values are base64-encoded in standard manifests and are not automatically encrypted at rest unless encryption at rest is configured.

## Cleanup

```bash
kubectl delete -f configmap-pod.yaml
kubectl delete -f secret-pod.yaml
kubectl delete configmap app-settings
kubectl delete secret demo-secret
```

## Challenge

1. Compare ConfigMap and Secret use cases.
2. What are environment variables versus mounted configuration files?
3. Why is base64 not encryption?
