# Getting Started Guide

## Project Overview

Your **NestJS + Angular DevOps Learning App** is now ready! This is a fully containerized, Kubernetes-ready application designed specifically for learning DevOps practices.

### What's Been Set Up

✅ **Backend (NestJS)**
- REST API with Todo endpoints (CRUD operations)
- CORS enabled for frontend communication
- Ready for Docker and Kubernetes deployment

✅ **Frontend (Angular)**
- Modern Angular 19 setup with routing
- Ready to build a UI for the Todo API

✅ **Docker Setup**
- Multi-stage Dockerfiles for optimized images
- Docker Compose for local development with hot-reload
- Health checks configured

✅ **Kubernetes Manifests**
- Deployment configurations for both backend and frontend
- Service definitions for networking
- Namespace and ConfigMap setup
- Resource requests/limits and health probes

✅ **CI/CD Pipeline**
- GitHub Actions workflow for automated builds
- Linting, building, and testing automation

✅ **Environment Management**
- `.env.example` files for configuration
- Ready for dev/prod environment separation

---

## Quick Start Options

### Option 1: Local Development (npm)

**Start Backend:**
```bash
cd backend
npm install
npm run start:dev
```
Backend runs at: `http://localhost:3000`

**Start Frontend (new terminal):**
```bash
cd frontend
npm install
npm start
```
Frontend runs at: `http://localhost:4200`

**Test the API:**
```bash
curl http://localhost:3000/api/todos
```

---

### Option 2: Docker Compose (Easiest)

```bash
# From project root
docker-compose up

# In another terminal, test the API
curl http://localhost:3000/api/todos
```

Both services start automatically with proper networking!

**Stop everything:**
```bash
docker-compose down
```

---

### Option 3: Kubernetes (Advanced Learning)

**Prerequisites:**
- Docker Desktop with Kubernetes enabled, OR
- Minikube installed

**Deploy:**
```bash
# Create namespace and deploy backend
kubectl apply -f k8s/config.yaml
kubectl apply -f k8s/backend.yaml

# Deploy frontend
kubectl apply -f k8s/frontend.yaml

# Watch deployment
kubectl get pods --watch
```

**Access services:**
```bash
# Port forward backend
kubectl port-forward service/backend-service 3000:3000

# Port forward frontend (new terminal)
kubectl port-forward service/frontend-service 4200:80

# Test
curl http://localhost:3000/api/todos
```

---

## Learning Path

### Day 1-2: Understanding the Codebase
1. Explore backend code in `backend/src/`
2. Explore frontend code in `frontend/src/app/`
3. Review the API endpoints defined in `app.controller.ts`

### Day 3-4: Docker
1. Read the Dockerfiles in `backend/` and `frontend/`
2. Complete exercises 1.1-1.3 in [DEVOPS_GUIDE.md](DEVOPS_GUIDE.md)
3. Understand multi-stage builds and why they matter
4. Build images and run containers individually

### Day 5-6: Docker Compose
1. Review `docker-compose.yml`
2. Complete exercises 2.1-2.5 in [DEVOPS_GUIDE.md](DEVOPS_GUIDE.md)
3. Learn about networking, volumes, and health checks
4. Practice modifying code and seeing hot-reload

### Day 7-10: Kubernetes
1. Enable Kubernetes in Docker Desktop or install Minikube
2. Review K8s manifests in `k8s/`
3. Complete exercises 3.1-3.10 in [DEVOPS_GUIDE.md](DEVOPS_GUIDE.md)
4. Learn about Deployments, Services, ConfigMaps, Namespaces
5. Practice scaling, rolling updates, and rollbacks

### Week 2+: CI/CD & Production
1. Push to GitHub and enable Actions
2. Review `.github/workflows/build.yml`
3. Add Docker Hub integration
4. Deploy to cloud provider (AWS/GCP/Azure)

---

## API Reference

### Health Check
```bash
GET /api/hello
```
Response:
```json
{ "message": "Hello from NestJS!" }
```

### Get All Todos
```bash
GET /api/todos
```

### Get Single Todo
```bash
GET /api/todos/:id
```

### Create Todo
```bash
POST /api/todos
Content-Type: application/json

{ "title": "Learn Kubernetes" }
```

### Update Todo
```bash
PUT /api/todos/:id
Content-Type: application/json

{ "completed": true }
```

### Delete Todo
```bash
DELETE /api/todos/:id
```

---

## Project Structure

```
nest-angular-devops-app/
├── backend/                    # NestJS application
│   ├── src/
│   │   ├── app.controller.ts   # API endpoints
│   │   ├── app.service.ts      # Business logic
│   │   ├── app.module.ts       # Module definition
│   │   └── main.ts             # App entry point
│   ├── Dockerfile              # Container definition
│   ├── package.json
│   └── tsconfig.json
│
├── frontend/                   # Angular application
│   ├── src/
│   │   ├── app/
│   │   │   └── app.ts          # Main component
│   │   ├── index.html
│   │   └── main.ts
│   ├── Dockerfile              # Container definition
│   ├── package.json
│   └── angular.json
│
├── k8s/                        # Kubernetes manifests
│   ├── backend.yaml            # Backend deployment & service
│   ├── frontend.yaml           # Frontend deployment & service
│   └── config.yaml             # ConfigMap & namespace
│
├── .github/workflows/          # CI/CD pipelines
│   └── build.yml               # GitHub Actions workflow
│
├── docker-compose.yml          # Local development orchestration
├── README.md                   # Project overview
├── DEVOPS_GUIDE.md            # Complete DevOps learning guide
└── GETTING_STARTED.md         # This file
```

---

## Useful Commands Cheatsheet

### Docker
```bash
docker build -t app-name .                    # Build image
docker run -p 3000:3000 app-name             # Run container
docker-compose up                             # Start all services
docker logs container-id                      # View logs
docker ps                                     # List containers
```

### Kubernetes
```bash
kubectl apply -f file.yaml                    # Deploy
kubectl get pods                              # List pods
kubectl logs pod-name                         # View logs
kubectl port-forward service/name 3000:3000  # Access service
kubectl scale deployment name --replicas=3   # Scale
kubectl delete -f file.yaml                   # Delete resources
```

### Git & GitHub
```bash
git add .
git commit -m "message"
git push origin main
```

---

## Troubleshooting

### Docker Compose won't start?
```bash
# Clean up containers and volumes
docker-compose down -v

# Rebuild images
docker-compose build --no-cache

# Try again
docker-compose up
```

### Kubernetes pods not running?
```bash
# Check pod status
kubectl describe pod pod-name

# View logs
kubectl logs pod-name

# Delete and redeploy
kubectl delete -f k8s/
kubectl apply -f k8s/
```

### Port already in use?
```bash
# Change port in docker-compose.yml
# OR use different port for port-forward
kubectl port-forward service/backend-service 3001:3000
```

---

## Next Steps

1. **Follow the Learning Path** above
2. **Read [DEVOPS_GUIDE.md](DEVOPS_GUIDE.md)** for detailed exercises
3. **Try each option** (npm, Docker Compose, Kubernetes)
4. **Make modifications** to the code and redeploy
5. **Push to GitHub** and enable Actions
6. **Deploy to cloud** when ready

---

## Key Learning Points

- **Docker**: Package applications in containers
- **Docker Compose**: Orchestrate multiple containers locally
- **Kubernetes**: Orchestrate containers at scale
- **CI/CD**: Automate building, testing, and deployment
- **Environment Management**: Different configs for different environments
- **Health Checks**: Make sure services are running properly
- **Logging**: Monitor what's happening inside containers

---

## Additional Resources

- [NestJS Documentation](https://docs.nestjs.com/)
- [Angular Documentation](https://angular.dev/)
- [Docker Documentation](https://docs.docker.com/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
- [GitHub Actions Documentation](https://docs.github.com/en/actions)

---

Happy learning! 🚀
