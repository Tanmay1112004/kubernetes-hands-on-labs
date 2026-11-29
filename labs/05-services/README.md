# Lab 05 — Services

**Goal:** Give a group of Pods a stable network endpoint.

## Deploy the application

```bash
kubectl apply -f ../04-deployments/nginx-deployment.yaml
kubectl apply -f service-clusterip.yaml
kubectl get pods -o wide
kubectl get svc
kubectl describe svc nginx-lab
kubectl get endpointslices
```

## Test from a temporary Pod

```bash
kubectl run curl-test --image=curlimages/curl:latest --restart=Never --rm -it -- sh
```

Inside the temporary container:

```sh
curl http://nginx-lab
exit
```

## NodePort (optional)

```bash
kubectl apply -f service-nodeport.yaml
kubectl get svc nginx-lab-nodeport
```

The example uses NodePort `30080`. It may be accessed as `http://<node-ip>:30080` only if routing and host/cloud firewall rules permit it. Do not open this port broadly to the internet.

## Cleanup

```bash
kubectl delete -f service-nodeport.yaml --ignore-not-found
kubectl delete -f service-clusterip.yaml
kubectl delete -f ../04-deployments/nginx-deployment.yaml
```

## Challenge

1. What is the difference between ClusterIP and NodePort?
2. What happens if the Service selector does not match any Pod labels?
3. Why do applications normally connect to a Service instead of a Pod IP?
