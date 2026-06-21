#!/bin/bash

# E-Voting System - Local Cluster Management

echo "E-Voting System - Cluster Control"
echo "=================================="
echo ""

case "$1" in
  start)
    echo "Starting cluster..."
    docker compose -f "D:\e voting system\docker-compose.yml" up -d
    echo "Cluster started. Services available at:"
    echo "  Frontend: http://localhost"
    echo "  Backend API: http://localhost:8080"
    echo "  PostgreSQL: localhost:5432"
    echo "  Redis: localhost:6379"
    ;;
  stop)
    echo "Stopping cluster..."
    docker compose -f "D:\e voting system\docker-compose.yml" down
    echo "Cluster stopped."
    ;;
  status)
    echo "Cluster status:"
    docker compose -f "D:\e voting system\docker-compose.yml" ps
    ;;
  logs)
    echo "Streaming logs (Ctrl+C to exit)..."
    docker compose -f "D:\e voting system\docker-compose.yml" logs -f $2
    ;;
  rebuild)
    echo "Rebuilding images..."
    docker build -t evoting-backend:latest "D:\e voting system\evoting-backend"
    docker build -t evoting-frontend:latest "D:\e voting system\evoting-frontend"
    echo "Images rebuilt."
    ;;
  clean)
    echo "Removing cluster and volumes..."
    docker compose -f "D:\e voting system\docker-compose.yml" down -v
    echo "Cluster cleaned."
    ;;
  *)
    echo "Usage: $0 {start|stop|status|logs|rebuild|clean}"
    echo ""
    echo "Commands:"
    echo "  start      - Start the cluster"
    echo "  stop       - Stop the cluster"
    echo "  status     - Show cluster status"
    echo "  logs       - Stream logs (optionally specify service: backend, frontend, postgres, redis)"
    echo "  rebuild    - Rebuild images"
    echo "  clean      - Remove cluster and volumes"
    ;;
esac
