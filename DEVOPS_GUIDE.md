# DevOps Learning Guide

This guide walks you through the DevOps concepts implemented in this project.

## 1. Containerization with Docker

### What You'll Learn:
- How to create Dockerfiles for Node.js applications
- Multi-stage builds for optimized images
- Container image best practices

### Key Files:
- `backend/Dockerfile` - Backend containerization
- `frontend/Dockerfile` - Frontend containerization

### Exercises:

**Exercise 1.1: Build Docker Images**
```bash
# Build backend image
cd backend
docker build -t nest-angular-devops-app/backend:1.0 .

# Build frontend image
cd ../frontend
docker build -t nest-angular-devops-app/frontend:1.0 .

# View images
docker images | grep nest-angular
```

**Exercise 1.2: Run Containers Individually**
```bash
# Run backend
docker run -p 3000:3000 nest-angular-devops-app/backend:1.0

# In another terminal, run frontend
docker run -p 4200:4200 nest-angular-devops-app/frontend:1.0
```

**Exercise 1.3: View Container Logs**
```bash
docker logs <container-id>
docker logs -f <container-id>  # Follow logs
```

---

## 2. Local Orchestration with Docker Compose

### What You'll Learn:
- Service orchestration and networking
- Volume mounting for development
- Environment variables and configurations
- Health checks

### Key File:
- `docker-compose.yml`

### Exercises:

**Exercise 2.1: Start All Services**
```bash
# Start services in foreground
docker-compose up

# Or in background
docker-compose up -d
```

**Exercise 2.2: Check Service Status**
```bash
docker-compose ps
docker-compose logs backend
docker-compose logs frontend
```

**Exercise 2.3: Test Service Communication**
```bash
# The frontend should be able to reach backend at http://backend:3000
curl http://localhost:3000/api/todos
```

**Exercise 2.4: Modify Code and See Hot Reload**
```bash
# Edit a file in backend/src/app.service.ts
# Watch the container logs and see the changes reload automatically
```

**Exercise 2.5: Stop and Clean Up**
```bash
# Stop services
docker-compose down

# Stop and remove volumes
docker-compose down -v

# View running containers
docker-compose ps
```

---

## 3. Kubernetes Orchestration

### What You'll Learn:
- Kubernetes Deployments and Replicas
- Services and networking
- ConfigMaps for configuration
- Health checks and probes
- Resource limits and requests
- Namespaces

### Key Files:
- `k8s/backend.yaml` - Backend deployment and service
- `k8s/frontend.yaml` - Frontend deployment and service
- `k8s/config.yaml` - Configuration and namespace

### Prerequisites:
- Docker Desktop with Kubernetes enabled, OR
- Minikube, OR
- Cloud Kubernetes cluster (GKE, EKS, AKS)

### Exercises:

**Exercise 3.1: Enable Kubernetes (Docker Desktop)**
```
Settings → Kubernetes → Enable Kubernetes
```

**Exercise 3.2: Create Namespace**
```bash
kubectl apply -f k8s/config.yaml

# Verify
kubectl get namespaces
kubectl describe namespace nest-angular-app
```

**Exercise 3.3: Build and Load Images (Docker Desktop)**
```bash
# Build images
docker build -t nest-angular-devops-app/backend:1.0 ./backend
docker build -t nest-angular-devops-app/frontend:1.0 ./frontend

# Tag for local use
docker tag nest-angular-devops-app/backend:1.0 nest-angular-devops-app/backend:latest
docker tag nest-angular-devops-app/frontend:1.0 nest-angular-devops-app/frontend:latest
```

**Exercise 3.4: Deploy Backend**
```bash
# Apply backend deployment
kubectl apply -f k8s/backend.yaml

# Check status
kubectl get pods -l app=backend
kubectl get service backend-service
kubectl describe deployment backend-deployment
```

**Exercise 3.5: Deploy Frontend**
```bash
# Apply frontend deployment
kubectl apply -f k8s/frontend.yaml

# Check status
kubectl get pods -l app=frontend
kubectl get service frontend-service
kubectl describe deployment frontend-deployment
```

**Exercise 3.6: Monitor Deployments**
```bash
# Watch pods starting
kubectl get pods --watch

# View pod logs
kubectl logs <pod-name>
kubectl logs -f <pod-name>  # Follow logs

# Execute commands in pod
kubectl exec -it <pod-name> -- /bin/sh
```

**Exercise 3.7: Test Service Communication**
```bash
# Port forward to backend
kubectl port-forward service/backend-service 3000:3000

# In another terminal, port forward to frontend
kubectl port-forward service/frontend-service 4200:4200

# Test API
curl http://localhost:3000/api/todos
```

**Exercise 3.8: Scale Deployments**
```bash
# Scale backend to 3 replicas
kubectl scale deployment backend-deployment --replicas=3

# Verify
kubectl get pods -l app=backend

# Scale back down
kubectl scale deployment backend-deployment --replicas=1
```

**Exercise 3.9: Update Deployment Image**
```bash
# Update image tag
kubectl set image deployment/backend-deployment backend=nest-angular-devops-app/backend:2.0

# Watch rollout
kubectl rollout status deployment/backend-deployment

# Rollback if needed
kubectl rollout undo deployment/backend-deployment
```

**Exercise 3.10: Clean Up**
```bash
# Delete all resources in namespace
kubectl delete namespace nest-angular-app

# Or delete specific resources
kubectl delete -f k8s/
```

---

## 4. CI/CD Pipelines with GitHub Actions

### What You'll Learn:
- Automated testing and building
- Docker image creation in pipelines
- Push to registries
- Deployment automation

### Key File:
- `.github/workflows/build.yml`

### Exercises:

**Exercise 4.1: Push to GitHub**
```bash
# Initialize git repo
git init

# Add GitHub remote
git remote add origin https://github.com/YOUR-USERNAME/nest-angular-devops-app.git

# Push code
git add .
git commit -m "Initial commit"
git branch -M main
git push -u origin main
```

**Exercise 4.2: Watch Workflow Execution**
- Go to GitHub repository
- Click "Actions" tab
- Watch the workflow run
- Check logs for each job

**Exercise 4.3: Add Docker Hub Push**
Edit `.github/workflows/build.yml` to add:
```yaml
- name: Push to Docker Hub
  if: github.ref == 'refs/heads/main'
  run: |
    echo ${{ secrets.DOCKER_PASSWORD }} | docker login -u ${{ secrets.DOCKER_USERNAME }} --password-stdin
    docker push nest-angular-devops-app/backend:latest
    docker push nest-angular-devops-app/frontend:latest
```

Set GitHub secrets:
- Go to Settings → Secrets and variables → Actions
- Add `DOCKER_USERNAME` and `DOCKER_PASSWORD`

---

## 5. Environment Configuration

### What You'll Learn:
- Managing configuration across environments
- Secrets management
- Environment-specific builds

### Key Files:
- `backend/.env.example`
- `frontend/.env.example`

### Exercises:

**Exercise 5.1: Create .env Files**
```bash
# Backend
cp backend/.env.example backend/.env

# Frontend  
cp frontend/.env.example frontend/.env
```

**Exercise 5.2: Add Environment-Specific Config**

**backend/.env (development):**
```
NODE_ENV=development
PORT=3000
LOG_LEVEL=debug
```

**backend/.env.production:**
```
NODE_ENV=production
PORT=3000
LOG_LEVEL=error
```

**Exercise 5.3: Use in Docker Compose**
Update `docker-compose.yml` to load from `.env` files.

---

## 6. Production Deployment Scenarios

### Exercise 6.1: AWS ECS
Create CloudFormation templates to deploy to AWS ECS.

### Exercise 6.2: Google Cloud GKE
Deploy Kubernetes manifests to Google Cloud.

### Exercise 6.3: Azure Kubernetes Service
Deploy to AKS with proper networking and ingress.

---

## Quick Reference

### Docker Commands
```bash
docker build -t image-name .
docker run -p 3000:3000 image-name
docker logs container-id
docker ps
docker exec -it container-id /bin/sh
```

### Docker Compose Commands
```bash
docker-compose up
docker-compose up -d
docker-compose down
docker-compose logs
docker-compose ps
```

### Kubernetes Commands
```bash
kubectl apply -f file.yaml
kubectl get pods/services/deployments
kubectl delete pod/service/deployment name
kubectl logs pod-name
kubectl port-forward service/name 3000:3000
kubectl scale deployment name --replicas=3
kubectl rollout status deployment/name
kubectl rollout undo deployment/name
```

### GitHub Actions
- Workflows defined in `.github/workflows/`
- Triggered by push, pull request, schedule, etc.
- Access logs in GitHub Actions tab
- Set secrets in repository settings

---

## Troubleshooting

### Docker Issues
```bash
# Remove dangling images
docker image prune -a

# Check disk usage
docker system df

# Clean everything
docker system prune -a
```

### Kubernetes Issues
```bash
# Check cluster status
kubectl cluster-info

# Describe problematic resource
kubectl describe pod pod-name

# Check events
kubectl get events

# View resource logs
kubectl logs pod-name
kubectl logs pod-name -c container-name
```

---

## Next Steps

1. **Advanced Docker**: 
   - Create private Docker registry
   - Implement CI/CD image scanning
   - Optimize image sizes further

2. **Advanced Kubernetes**:
   - Setup Ingress controller
   - Configure persistent volumes
   - Implement auto-scaling (HPA)
   - Setup service mesh (Istio)

3. **Advanced CI/CD**:
   - Automated deployments to multiple environments
   - Canary deployments
   - Blue-green deployments
   - Smoke tests after deployment

4. **Monitoring & Logging**:
   - Setup Prometheus and Grafana
   - ELK stack for logging
   - Distributed tracing with Jaeger

5. **Security**:
   - Container scanning
   - Network policies
   - RBAC setup
   - Secret management (HashiCorp Vault)
