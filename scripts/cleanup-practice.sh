#!/usr/bin/env bash
set -euo pipefail

NAMESPACE="k8s-practice"

echo "This will delete namespace: ${NAMESPACE}"
read -r -p "Type DELETE-${NAMESPACE} to continue: " confirmation

if [[ "${confirmation}" != "DELETE-${NAMESPACE}" ]]; then
  echo "Cleanup cancelled."
  exit 1
fi

kubectl delete namespace "${NAMESPACE}" --ignore-not-found
echo "Practice namespace cleanup requested."
