#!/bin/bash

set -e

echo "🚀 Setting up Kubernetes cluster for microservices..."

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl not found. Please install kubectl first."
    exit 1
fi

# Check if kind is available (using kind for local development)
if ! command -v kind &> /dev/null; then
    echo "❌ kind not found. Please install kind first."
    echo "Visit: https://kind.sigs.k8s.io/docs/user/quick-start/"
    exit 1
fi

# Create kind cluster if it doesn't exist
if ! kind get clusters | grep -q "microservices"; then
    echo "📦 Creating kind cluster..."
    cat <<EOF | kind create cluster --name microservices --config=-
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
nodes:
- role: control-plane
  kubeadmConfigPatches:
  - |
    kind: InitConfiguration
    nodeRegistration:
      kubeletExtraArgs:
        node-labels: "ingress-ready=true"
  extraPortMappings:
  - containerPort: 80
    hostPort: 8080
    protocol: TCP
  - containerPort: 443
    hostPort: 8443
    protocol: TCP
- role: worker
- role: worker
EOF
else
    echo "✅ Kind cluster 'microservices' already exists"
fi

# Set kubectl context
kubectl config use-context kind-microservices

echo "🏗️  Applying Kubernetes manifests..."

# Apply infrastructure first
echo "📦 Setting up infrastructure..."
kubectl apply -f k8s/infrastructure/

# Wait for infrastructure to be ready
echo "⏳ Waiting for infrastructure to be ready..."
kubectl wait --for=condition=ready pod -l app=postgres-users -n infrastructure --timeout=300s
kubectl wait --for=condition=ready pod -l app=redis-cache -n infrastructure --timeout=300s
kubectl wait --for=condition=ready pod -l app=rabbitmq -n infrastructure --timeout=300s

echo "✅ Infrastructure is ready!"

# Build and load images (for local development)
echo "🔨 Building and loading Docker images..."
docker build -t user-service:latest ./services/user-service/
docker build -t api-gateway:latest ./services/api-gateway/

kind load docker-image user-service:latest --name microservices
kind load docker-image api-gateway:latest --name microservices

echo "🚀 Infrastructure setup complete!"
echo ""
echo "📋 Next steps:"
echo "1. Apply service manifests: kubectl apply -f k8s/services/"
echo "2. Port forward to access services: ./scripts/port-forward.sh"
echo "3. Check logs: ./scripts/logs.sh"
echo ""
echo "🌐 Access points:"
echo "- API Gateway: http://localhost:8080"
echo "- RabbitMQ Management: kubectl port-forward -n infrastructure svc/rabbitmq 15672:15672"