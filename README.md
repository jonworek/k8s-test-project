# Microservices Kubernetes Project

A comprehensive Ruby on Rails microservices architecture deployed on Kubernetes, designed for learning distributed systems, service mesh, and container orchestration.

## 🏗️ Architecture

This project demonstrates a realistic microservices setup with:

- **User Service** (Port 3000): Authentication, user management
- **Order Service** (Port 3001): Order processing, state management
- **Payment Service** (Port 3002): Payment processing 
- **Notification Service** (Port 3003): Email/SMS notifications
- **API Gateway**: Single entry point, routing, load balancing

### Infrastructure Components

- **PostgreSQL**: Separate databases per service
- **Redis**: Caching and Sidekiq job queues
- **RabbitMQ**: Message broker for async communication
- **Nginx**: API Gateway and reverse proxy

## 🚀 Quick Start

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [kind](https://kind.sigs.k8s.io/docs/user/quick-start/) (for local cluster)
- [Helm](https://helm.sh/docs/intro/install/) (optional)
- [Skaffold](https://skaffold.dev/docs/install/) (optional)

### 1. Setup Local Cluster

```bash
# Create and configure kind cluster
./scripts/setup-cluster.sh
```

### 2. Deploy Services

```bash
# Apply all Kubernetes manifests
kubectl apply -f k8s/infrastructure/
kubectl apply -f k8s/services/

# Or use Kustomize
kubectl apply -k .
```

### 3. Access Services

```bash
# Port forward to API Gateway
kubectl port-forward -n microservices svc/api-gateway 8080:80

# Access API Gateway
curl http://localhost:8080/health
```

## 📁 Project Structure

```
├── services/              # Microservice applications
│   ├── user-service/      # User authentication & management
│   ├── order-service/     # Order processing
│   ├── payment-service/   # Payment handling
│   ├── notification-service/ # Notifications
│   └── api-gateway/       # Nginx-based gateway
├── shared/                # Shared libraries and templates
│   ├── gems/             # Common Ruby gems
│   └── k8s-base/         # Reusable K8s templates
├── k8s/                  # Kubernetes manifests
│   ├── infrastructure/   # Databases, message queues
│   ├── services/         # Microservice deployments
│   └── overlays/         # Environment-specific configs
├── helm/                 # Helm charts
├── scripts/              # Automation scripts
└── observability/        # Monitoring and tracing
```

## 🔧 Development Workflow

### Local Development with Skaffold

```bash
# Start development with hot reload
skaffold dev

# Build and deploy
skaffold run
```

### Manual Development

```bash
# Build images
docker build -t user-service:latest ./services/user-service/
docker build -t api-gateway:latest ./services/api-gateway/

# Load into kind cluster
kind load docker-image user-service:latest --name microservices
kind load docker-image api-gateway:latest --name microservices

# Apply manifests
kubectl apply -k .
```

## 🧪 Testing the System

### Create a User

```bash
curl -X POST http://localhost:8080/api/v1/users \
  -H "Content-Type: application/json" \
  -d '{
    "user": {
      "first_name": "John",
      "last_name": "Doe", 
      "email": "john@example.com",
      "password": "password123"
    }
  }'
```

### Login

```bash
curl -X POST http://localhost:8080/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "john@example.com",
    "password": "password123"
  }'
```

### Create an Order

```bash
curl -X POST http://localhost:8080/api/v1/orders \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_JWT_TOKEN" \
  -d '{
    "order": {
      "total_amount": 99.99,
      "items": "Product A, Product B"
    }
  }'
```

## 📊 Monitoring & Observability

### Access Infrastructure

```bash
# RabbitMQ Management UI
kubectl port-forward -n infrastructure svc/rabbitmq 15672:15672
# Visit http://localhost:15672 (guest/guest)

# View logs
kubectl logs -f deployment/user-service -n microservices
kubectl logs -f deployment/rabbitmq -n infrastructure
```

### View All Resources

```bash
# List all pods
kubectl get pods --all-namespaces

# Check service status
kubectl get svc --all-namespaces

# View events
kubectl get events --all-namespaces --sort-by=.metadata.creationTimestamp
```

## 🎯 Learning Objectives

This project teaches:

### Kubernetes Concepts
- **Deployments & Services**: Container orchestration
- **ConfigMaps & Secrets**: Configuration management
- **Namespaces**: Resource isolation
- **HPA**: Horizontal Pod Autoscaling
- **Ingress**: External access management
- **PVC**: Persistent storage

### Microservices Patterns
- **Service Discovery**: DNS-based service location
- **Load Balancing**: Traffic distribution
- **Circuit Breaker**: Fault tolerance
- **Event-Driven Architecture**: Async communication
- **Database per Service**: Data isolation
- **API Gateway**: Single entry point

### DevOps Practices
- **Infrastructure as Code**: Declarative configurations
- **Container Orchestration**: Automated deployment
- **Service Mesh**: Advanced networking (Istio)
- **Observability**: Monitoring, logging, tracing
- **GitOps**: Version-controlled deployments

## 🛠️ Advanced Features

### Helm Deployment

```bash
# Install with Helm
helm install microservices ./helm/charts/microservice
```

### Istio Service Mesh

```bash
# Install Istio
kubectl apply -f observability/service-mesh/istio/
```

### Monitoring Stack

```bash
# Deploy Prometheus & Grafana
kubectl apply -f observability/elastic-stack/
```

## 🔒 Security Considerations

- **Network Policies**: Inter-service communication rules
- **RBAC**: Role-based access control
- **TLS**: Encrypted communication
- **Secrets Management**: Secure credential storage
- **Image Scanning**: Container vulnerability assessment

## 🚨 Troubleshooting

### Common Issues

1. **Pod Stuck in Pending**: Check resource constraints
2. **ImagePullBackOff**: Verify image tags and registry access
3. **CrashLoopBackOff**: Check application logs and health checks
4. **Service Unavailable**: Verify service selectors and ports

### Debug Commands

```bash
# Describe problematic resources
kubectl describe pod POD_NAME -n NAMESPACE
kubectl describe svc SERVICE_NAME -n NAMESPACE

# View logs
kubectl logs POD_NAME -n NAMESPACE
kubectl logs -f deployment/DEPLOYMENT_NAME -n NAMESPACE

# Execute into containers
kubectl exec -it POD_NAME -n NAMESPACE -- /bin/bash
```

## 📚 Next Steps

1. **Scale the system**: Add more services and complexity
2. **Implement monitoring**: Add Prometheus, Grafana, Jaeger
3. **Add security**: Implement proper authentication, RBAC
4. **Service mesh**: Deploy Istio for advanced networking
5. **CI/CD**: Automate deployments with GitOps
6. **Multi-environment**: Set up staging and production

## 🤝 Contributing

This is a learning project! Feel free to:
- Add new microservices
- Implement additional patterns
- Improve documentation
- Add monitoring and alerts
- Enhance security

## 📝 License

MIT License - feel free to use this for learning and experimentation!