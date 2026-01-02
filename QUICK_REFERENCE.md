# 🚀 Quick Reference Card

## 5-Second Start

```bash
cd c:\Users\djha\Documents\MyWorkSpace\nest-angular-devops-app
docker-compose up
```

Then open:
- Frontend: http://localhost:4200
- Backend API: http://localhost:3000/api

---

## Three Ways to Run This App

### 1️⃣ Docker Compose (RECOMMENDED FOR LEARNING)
```bash
docker-compose up              # Start
curl http://localhost:3000/api/todos  # Test
docker-compose down -v         # Stop & clean
```

### 2️⃣ Local npm
```bash
# Terminal 1
cd backend && npm install && npm run start:dev

# Terminal 2  
cd frontend && npm install && npm start
```

### 3️⃣ Kubernetes
```bash
kubectl apply -f k8s/
kubectl port-forward svc/backend-service 3000:3000
kubectl port-forward svc/frontend-service 4200:80
```

---

## Essential Commands

```bash
# View status
docker-compose ps
docker-compose logs backend
docker-compose logs -f          # Follow logs

# Build images
docker build -t app/backend ./backend
docker build -t app/frontend ./frontend

# Kubernetes
kubectl get pods
kubectl describe pod <pod-name>
kubectl logs <pod-name>
kubectl scale deployment backend-deployment --replicas=3
```

---

## Test the API

```bash
# Health check
curl http://localhost:3000/api/hello

# Get todos
curl http://localhost:3000/api/todos

# Create todo
curl -X POST http://localhost:3000/api/todos \
  -H "Content-Type: application/json" \
  -d '{"title":"Learn Docker"}'

# Update todo
curl -X PUT http://localhost:3000/api/todos/1 \
  -H "Content-Type: application/json" \
  -d '{"completed":true}'

# Delete todo
curl -X DELETE http://localhost:3000/api/todos/1
```

---

## Project Files

| File | Use It For |
|------|-----------|
| 📖 **PROJECT_SUMMARY.md** | Overview (YOU'RE HERE) |
| 📘 **GETTING_STARTED.md** | Quick start guide |
| 📕 **DEVOPS_GUIDE.md** | 40+ learning exercises |
| 📄 **README.md** | Project & API reference |
| 🐳 **docker-compose.yml** | Development setup |
| ☸️ **k8s/** | Kubernetes manifests |
| 🔄 **.github/workflows/** | CI/CD pipeline |

---

## Troubleshooting

```bash
# Port already in use?
docker-compose down -v
docker-compose up

# Check what's running
docker ps
kubectl get all

# View logs
docker-compose logs backend
kubectl logs <pod-name>

# Clean everything
docker-compose down -v
docker system prune -a
kubectl delete namespace nest-angular-app
```

---

## Learning Path

**Day 1-2**: Start with Docker Compose
- Run `docker-compose up`
- Test APIs with curl
- Read GETTING_STARTED.md

**Day 3-4**: Learn Docker basics
- Read backend/Dockerfile
- Read frontend/Dockerfile
- Work through Docker exercises in DEVOPS_GUIDE.md

**Day 5-7**: Master Docker Compose
- Understand networking and volumes
- Complete Docker Compose exercises
- Practice hot-reload development

**Week 2**: Learn Kubernetes
- Enable Kubernetes in Docker Desktop
- Read k8s manifest files
- Complete Kubernetes exercises
- Practice scaling and updates

**Week 3+**: CI/CD & Production
- Push to GitHub
- Enable GitHub Actions
- Deploy to cloud

---

## File Tree

```
nest-angular-devops-app/
├── backend/              ← NestJS API
├── frontend/             ← Angular UI
├── k8s/                  ← Kubernetes configs
├── .github/workflows/    ← GitHub Actions
├── docker-compose.yml    ← Development (START HERE!)
├── docker-compose.prod.yml
├── PROJECT_SUMMARY.md    ← This file
├── GETTING_STARTED.md
├── DEVOPS_GUIDE.md
├── Makefile
├── .gitignore
└── README.md
```

---

## Key Concepts

- **Docker**: Package apps in containers 📦
- **Docker Compose**: Run multiple containers locally 🔧
- **Kubernetes**: Production container orchestration ☸️
- **CI/CD**: Automate build & deploy 🔄
- **Health Checks**: Monitor service health ❤️
- **Scaling**: Handle more load 📈
- **Rolling Updates**: Zero-downtime deployments 🔄

---

## What You'll Learn

✅ Containerizing applications  
✅ Multi-container orchestration  
✅ Production Kubernetes deployments  
✅ Automated CI/CD pipelines  
✅ Environment management  
✅ Container networking  
✅ Health checks & monitoring  
✅ Scaling applications  
✅ Cloud deployment  

---

## Quick Wins

1. **Run everything** → `docker-compose up`
2. **Test API** → `curl http://localhost:3000/api/todos`
3. **View logs** → `docker-compose logs -f`
4. **Scale backend** → `kubectl scale deployment backend-deployment --replicas=5`
5. **Rollback update** → `kubectl rollout undo deployment/backend-deployment`

---

## Next Steps

1. Run: `docker-compose up`
2. Read: [GETTING_STARTED.md](GETTING_STARTED.md)
3. Learn: Follow [DEVOPS_GUIDE.md](DEVOPS_GUIDE.md) exercises
4. Experiment: Modify code and redeploy
5. Practice: Try Kubernetes
6. Deploy: Push to GitHub & cloud

---

## Resources

- 📚 [NestJS Docs](https://docs.nestjs.com/)
- 📚 [Angular Docs](https://angular.dev/)
- 📚 [Docker Docs](https://docs.docker.com/)
- 📚 [Kubernetes Docs](https://kubernetes.io/docs/)
- 📚 [GitHub Actions Docs](https://docs.github.com/en/actions)

---

**Happy Learning! 🚀**

Questions? Check DEVOPS_GUIDE.md troubleshooting section.
