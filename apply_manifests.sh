# #!/bin/bash
# set -euo pipefail

# # Determine repository root (directory of this script)
# SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
# MANIFEST_DIR="$SCRIPT_DIR/manifests"

# if ! command -v kubectl >/dev/null 2>&1; then
#   echo "kubectl not found in PATH. Please install kubectl." >&2
#   exit 1
# fi

# if [ ! -d "$MANIFEST_DIR" ]; then
#   echo "Manifests directory not found: $MANIFEST_DIR" >&2
#   exit 1
# fi

# echo "Applying Kubernetes manifests from: $MANIFEST_DIR"

# # Apply namespace first if present
# if [ -f "$MANIFEST_DIR/namespace.yaml" ]; then
#   echo "Applying namespace.yaml first..."
#   kubectl apply -f "$MANIFEST_DIR/namespace.yaml"
# fi

# # Apply all manifests recursively
# kubectl apply -R -f "$MANIFEST_DIR"

# # Optionally wait for rollouts if there are Deployments/StatefulSets
# echo "Checking for Deployments and StatefulSets to wait for rollout..."
# set +e
# DEPLOYMENTS=$(kubectl get deploy --all-namespaces -o name 2>/dev/null)
# STATEFULSETS=$(kubectl get statefulset --all-namespaces -o name 2>/dev/null)
# set -e

# if [ -n "${DEPLOYMENTS:-}" ]; then
#   echo "$DEPLOYMENTS" | while read -r res; do
#     [ -z "$res" ] && continue
#     echo "Waiting for rollout: $res"
#     kubectl rollout status "$res" --timeout=120s || true
#   done
# fi

# if [ -n "${STATEFULSETS:-}" ]; then
#   echo "$STATEFULSETS" | while read -r res; do
#     [ -z "$res" ] && continue
#     echo "Waiting for rollout: $res"
#     kubectl rollout status "$res" --timeout=120s || true
#   done
# fi

# echo "All manifests applied."

kubectl apply -R -f manifests
