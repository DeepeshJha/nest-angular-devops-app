# NestJS + Angular DevOps Learning App

A simple full-stack web application built with NestJS (backend) and Angular (frontend) for learning DevOps practices including Docker, Kubernetes, CI/CD pipelines, and cloud deployment.

## Project Structure

```
nest-angular-devops-app/
├── backend/           # NestJS REST API
├── frontend/          # Angular SPA
├── docker-compose.yml # Local development setup
└── k8s/              # Kubernetes manifests
```

## Quick Start (Local Development)

### Using npm

**Backend:**
```bash
cd backend
npm install
npm run start
```

**Frontend:**
```bash
cd frontend
npm install
npm start
```

### Using Docker Compose

```bash
docker-compose up
```

Backend will be available at: `http://localhost:3000`
Frontend will be available at: `http://localhost:4200`

## API Endpoints

- `GET /api/hello` - Health check
- `GET /api/todos` - Get all todos
- `GET /api/todos/:id` - Get single todo
- `POST /api/todos` - Create new todo
- `PUT /api/todos/:id` - Update todo
- `DELETE /api/todos/:id` - Delete todo

## DevOps Learning Path

1. **Docker** - Containerize both services
2. **Docker Compose** - Orchestrate local development
3. **Kubernetes** - Deploy to K8s cluster
4. **CI/CD** - Setup automated builds and deployments
5. **Environment Management** - Configuration for different environments

## Tech Stack

- **Backend:** NestJS, TypeScript, Node.js
- **Frontend:** Angular 19, TypeScript
- **DevOps:** Docker, Kubernetes, GitHub Actions
- **Database:** In-memory (for demo purposes)
