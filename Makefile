.PHONY: help install build start stop logs clean test deploy-k8s

help:
	@echo "NestJS + Angular DevOps App - Common Commands"
	@echo ""
	@echo "Local Development:"
	@echo "  make install       - Install dependencies for backend and frontend"
	@echo "  make start-local   - Start backend and frontend (npm)"
	@echo "  make start-docker  - Start all services with Docker Compose"
	@echo "  make stop-docker   - Stop Docker Compose services"
	@echo ""
	@echo "Docker:"
	@echo "  make build-docker  - Build Docker images"
	@echo "  make logs-docker   - View Docker Compose logs"
	@echo "  make clean-docker  - Clean up Docker containers and volumes"
	@echo ""
	@echo "Kubernetes:"
	@echo "  make deploy-k8s    - Deploy to Kubernetes"
	@echo "  make logs-k8s      - View Kubernetes logs"
	@echo "  make clean-k8s     - Delete Kubernetes resources"
	@echo "  make scale-k8s     - Scale deployments (make scale-k8s REPLICAS=3)"
	@echo ""
	@echo "Testing:"
	@echo "  make test          - Run tests for backend and frontend"
	@echo "  make lint          - Run linters"
	@echo ""
	@echo "Utilities:"
	@echo "  make api-health    - Test API health endpoint"
	@echo "  make clean         - Clean up everything"

# Installation
install:
	@echo "Installing dependencies..."
	cd backend && npm install
	cd frontend && npm install
	@echo "Dependencies installed!"

# Local Development
start-local:
	@echo "Starting local development servers..."
	@echo "Backend will run on http://localhost:3000"
	@echo "Frontend will run on http://localhost:4200"
	@echo ""
	@echo "Starting backend... (Ctrl+C to stop)"
	cd backend && npm run start:dev &
	@sleep 5
	cd frontend && npm start

stop-local:
	@echo "Stopping local development servers..."
	@pkill -f "npm run start:dev" || true
	@pkill -f "ng serve" || true

# Docker
build-docker:
	@echo "Building Docker images..."
	docker build -t nest-angular-devops-app/backend:latest ./backend
	docker build -t nest-angular-devops-app/frontend:latest ./frontend
	@echo "Docker images built!"

start-docker:
	@echo "Starting services with Docker Compose..."
	docker-compose up -d
	@echo "Services started!"
	@echo "Backend: http://localhost:3000"
	@echo "Frontend: http://localhost:4200"

stop-docker:
	@echo "Stopping Docker Compose services..."
	docker-compose down

logs-docker:
	docker-compose logs -f

clean-docker:
	@echo "Cleaning up Docker resources..."
	docker-compose down -v
	docker system prune -f
	@echo "Docker cleanup complete!"

# Kubernetes
deploy-k8s:
	@echo "Deploying to Kubernetes..."
	kubectl apply -f k8s/config.yaml
	kubectl apply -f k8s/backend.yaml
	kubectl apply -f k8s/frontend.yaml
	@echo "Deployment complete!"
	@echo "Waiting for pods to be ready..."
	kubectl wait --for=condition=ready pod -l app=backend --timeout=300s
	kubectl wait --for=condition=ready pod -l app=frontend --timeout=300s
	@echo "All pods are ready!"

logs-k8s:
	@echo "Backend logs:"
	kubectl logs -l app=backend -f

status-k8s:
	@echo "Kubernetes Status:"
	kubectl get all
	@echo ""
	@echo "Pod Details:"
	kubectl describe pods

clean-k8s:
	@echo "Deleting Kubernetes resources..."
	kubectl delete namespace nest-angular-app
	@echo "Kubernetes cleanup complete!"

scale-k8s:
	@echo "Scaling backend deployment to $(REPLICAS) replicas..."
	kubectl scale deployment backend-deployment --replicas=$(REPLICAS)
	@echo "Scaled!"

# Testing
test:
	@echo "Running tests..."
	cd backend && npm test
	cd frontend && npm test

lint:
	@echo "Running linters..."
	cd backend && npm run lint
	cd frontend && npm run lint

# Utilities
api-health:
	@echo "Testing API health..."
	curl -s http://localhost:3000/api/hello | jq . || echo "Backend not available"

api-todos:
	@echo "Fetching todos..."
	curl -s http://localhost:3000/api/todos | jq . || echo "Backend not available"

# Cleanup
clean: clean-docker
	@echo "Full cleanup complete!"

# Development convenience
dev: build-docker start-docker
	@echo "Development environment ready!"
	@echo "Frontend: http://localhost:4200"
	@echo "Backend: http://localhost:3000"
	@echo "API: http://localhost:3000/api"

dev-stop: stop-docker
	@echo "Development environment stopped!"

# Production
prod-build: build-docker
	@echo "Production build complete!"

prod-up:
	docker-compose -f docker-compose.prod.yml up -d
	@echo "Production environment running!"

prod-down:
	docker-compose -f docker-compose.prod.yml down
	@echo "Production environment stopped!"
