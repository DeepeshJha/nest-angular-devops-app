# Your DevOps Learning Project Is Ready! 🚀

I've created a complete, production-ready NestJS + Angular application specifically designed for learning DevOps. Here's what you have:

---

## 📦 What's Included

### Backend (NestJS)
- **Todo API** with CRUD operations
- RESTful endpoints at `/api/todos`
- CORS enabled for frontend communication
- TypeScript with strict type checking
- ESLint and formatting configured

### Frontend (Angular)
- **Modern Angular 19** setup
- Routing configured
- Ready to build a UI for your API
- TypeScript strict mode
- Build optimization included

### DevOps Infrastructure

#### 🐳 Docker
- **Optimized Dockerfiles** with multi-stage builds for both services
- Minimal production image sizes
- Health checks configured
- `.dockerignore` for faster builds

#### 🔧 Docker Compose
- **Development environment** with hot-reload
- **Production configuration** with `docker-compose.prod.yml`
- Service networking and dependency management
- Health checks and automatic restart

#### ☸️ Kubernetes
- **Deployment manifests** for production-grade orchestration
- **Services** for networking and load balancing
- **ConfigMaps** for environment configuration
- **Namespace** for resource isolation
- Resource limits and requests
- Liveness and readiness probes
- Multiple replicas for high availability

#### 🔄 CI/CD Pipeline
- **GitHub Actions workflow** for automated builds
- Linting, testing, and Docker image building
- Ready for Docker Hub integration
- Ready for cloud deployment

#### ⚙️ Environment Management
- `.env.example` files for configuration
- Environment-specific configurations
- Development and production setups

---

## 🎯 How to Get Started

### Option 1: Start with Docker Compose (Recommended for Learning)
```bash
cd c:\Users\djha\Documents\MyWorkSpace\nest-angular-devops-app
docker-compose up
```
- Backend: http://localhost:3000
- Frontend: http://localhost:4200
- Services automatically linked and healthchecked

### Option 2: Local npm Development
```bash
# Terminal 1 - Backend
cd backend
npm install
npm run start:dev

# Terminal 2 - Frontend
cd frontend
npm install
npm start
```

### Option 3: Kubernetes (Advanced Learning)
```bash
kubectl apply -f k8s/
kubectl port-forward service/backend-service 3000:3000
kubectl port-forward service/frontend-service 4200:80
```

---

## 📚 Learning Resources in Your Project

1. **[GETTING_STARTED.md](GETTING_STARTED.md)** - Quick start guide with all three approaches
2. **[DEVOPS_GUIDE.md](DEVOPS_GUIDE.md)** - Comprehensive 40+ exercises covering:
   - Docker containerization
   - Docker Compose orchestration
   - Kubernetes deployment
   - CI/CD pipelines
   - Environment configuration
   - Troubleshooting

3. **[README.md](README.md)** - Project overview and API reference
4. **Makefile** - Convenient commands for common tasks

---

## 🛠️ Useful Commands

```bash
# Quick start (all services)
docker-compose up

# Using Makefile (Linux/Mac users)
make dev              # Start everything
make api-health       # Test API
make logs-docker      # View logs
make clean-docker     # Clean up

# Manual commands
docker-compose ps              # Check services
curl http://localhost:3000/api/todos  # Test API
docker-compose logs -f         # Follow logs
docker-compose down -v         # Clean up volumes
```

---

## 📖 Learning Path (Suggested Timeline)

**Week 1: Containerization**
- Day 1-2: Understand backend and frontend code
- Day 3-4: Learn Docker fundamentals
- Day 5-6: Master Docker Compose
- Day 7: Test everything locally

**Week 2: Orchestration**
- Day 1-3: Learn Kubernetes basics
- Day 4-5: Deploy and manage your app
- Day 6-7: Practice scaling and updates

**Week 3+: CI/CD & Production**
- Push to GitHub and enable Actions
- Set up Docker Hub integration
- Deploy to cloud provider

---

## 🏗️ Project Structure

```
nest-angular-devops-app/
├── backend/
│   ├── src/
│   │   ├── app.controller.ts   (API endpoints)
│   │   ├── app.service.ts      (Business logic)
│   │   └── main.ts
│   ├── Dockerfile
│   └── package.json
├── frontend/
│   ├── src/
│   │   ├── app/
│   │   └── main.ts
│   ├── Dockerfile
│   └── package.json
├── k8s/
│   ├── backend.yaml
│   ├── frontend.yaml
│   └── config.yaml
├── .github/workflows/
│   └── build.yml
├── docker-compose.yml
├── docker-compose.prod.yml
├── Makefile
├── GETTING_STARTED.md
├── DEVOPS_GUIDE.md
└── README.md
```

---

## 🔗 API Endpoints

All endpoints start with `/api`:

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/hello` | Health check |
| GET | `/todos` | Get all todos |
| GET | `/todos/:id` | Get single todo |
| POST | `/todos` | Create todo |
| PUT | `/todos/:id` | Update todo |
| DELETE | `/todos/:id` | Delete todo |

**Test example:**
```bash
curl http://localhost:3000/api/todos
curl -X POST http://localhost:3000/api/todos \
  -H "Content-Type: application/json" \
  -d '{"title": "Learn DevOps"}'
```

---

## 🎓 Key Concepts You'll Learn

1. **Docker**
   - Container images and Dockerfiles
   - Multi-stage builds
   - Container networking
   - Volume mounting
   - Health checks

2. **Docker Compose**
   - Service orchestration
   - Environment configuration
   - Dependency management
   - Development vs production setups

3. **Kubernetes**
   - Pods and Deployments
   - Services and load balancing
   - ConfigMaps and Secrets
   - Namespaces
   - Resource management
   - Health probes
   - Rolling updates

4. **CI/CD**
   - Automated testing
   - Image building
   - Pipeline orchestration
   - Deployment automation

5. **DevOps Best Practices**
   - Configuration management
   - Environment separation
   - Logging and monitoring
   - Security considerations

---

## ✅ Checklist to Get Started

- [ ] Navigate to the project folder
- [ ] Read [GETTING_STARTED.md](GETTING_STARTED.md)
- [ ] Try `docker-compose up` to test the setup
- [ ] Test the API: `curl http://localhost:3000/api/todos`
- [ ] Read [DEVOPS_GUIDE.md](DEVOPS_GUIDE.md) for detailed exercises
- [ ] Follow the learning path exercises
- [ ] Modify code and redeploy to see changes
- [ ] Push to GitHub and enable Actions
- [ ] Deploy to a cloud provider

---

## 🚀 Next Steps

1. **Start with Docker Compose**
   ```bash
   docker-compose up
   curl http://localhost:3000/api/todos
   ```

2. **Read the Guides**
   - GETTING_STARTED.md for quick reference
   - DEVOPS_GUIDE.md for detailed learning

3. **Follow the Exercises**
   - Each section in DEVOPS_GUIDE has hands-on exercises
   - Work through them systematically

4. **Experiment**
   - Modify the code and redeploy
   - Scale deployments up and down
   - Practice rolling updates
   - Try rolling back changes

5. **Push to GitHub**
   - Enable GitHub Actions
   - Watch CI/CD pipelines run
   - Integrate Docker Hub for image hosting

---

## 📝 Files Quick Reference

| File | Purpose |
|------|---------|
| `GETTING_STARTED.md` | Quick start guide (START HERE) |
| `DEVOPS_GUIDE.md` | Detailed learning with 40+ exercises |
| `README.md` | Project overview and API reference |
| `docker-compose.yml` | Development orchestration |
| `docker-compose.prod.yml` | Production orchestration |
| `backend/Dockerfile` | Backend containerization |
| `frontend/Dockerfile` | Frontend containerization |
| `k8s/backend.yaml` | Backend K8s manifests |
| `k8s/frontend.yaml` | Frontend K8s manifests |
| `k8s/config.yaml` | K8s ConfigMap & namespace |
| `.github/workflows/build.yml` | CI/CD pipeline |
| `Makefile` | Convenient commands |

---

## ⚡ Quick Commands

```bash
# Docker Compose (Easiest to start)
docker-compose up          # Start all services
docker-compose down        # Stop services
docker-compose logs -f     # Follow logs

# Health Check
curl http://localhost:3000/api/hello

# Kubernetes
kubectl apply -f k8s/              # Deploy
kubectl get pods --watch           # Watch pods
kubectl logs -f pod-name           # View logs
kubectl port-forward service/backend-service 3000:3000

# Development
cd backend && npm run start:dev     # Backend
cd frontend && npm start            # Frontend
```

---

## 🎯 Success Criteria

You'll know you've learned something when you can:

1. ✅ Explain what a Docker image and container are
2. ✅ Build and run Docker containers
3. ✅ Write a Dockerfile from scratch
4. ✅ Use Docker Compose to orchestrate services
5. ✅ Deploy to Kubernetes
6. ✅ Scale applications up and down
7. ✅ Set up CI/CD pipelines
8. ✅ Configure different environments
9. ✅ Monitor and troubleshoot deployments
10. ✅ Deploy to a cloud provider

---

## 🆘 Need Help?

1. Check the troubleshooting section in DEVOPS_GUIDE.md
2. Review the specific exercise in DEVOPS_GUIDE.md
3. Check logs: `docker-compose logs` or `kubectl logs`
4. Verify services are running: `docker-compose ps` or `kubectl get pods`
5. Check if ports are available: `netstat -an` (Windows) or `lsof -i` (Mac/Linux)

---

## 🎉 You're All Set!

Your complete DevOps learning environment is ready. Start with Docker Compose, work through the exercises, and you'll have hands-on experience with the entire modern DevOps stack.

**Next step:** Open [GETTING_STARTED.md](GETTING_STARTED.md) and run `docker-compose up`!

Happy learning! 🚀
