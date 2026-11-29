#!/usr/bin/env bash
set -euo pipefail

echo "===== CURRENT CONTEXT ====="
kubectl config current-context

echo
echo "===== NODES ====="
kubectl get nodes -o wide

echo
echo "===== ALL PODS ====="
kubectl get pods -A -o wide

echo
echo "===== SERVICES ====="
kubectl get services -A

echo
echo "===== RECENT EVENTS ====="
kubectl get events -A --sort-by=.metadata.creationTimestamp
