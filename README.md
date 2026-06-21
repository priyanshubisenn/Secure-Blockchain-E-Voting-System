# Secure-Blockchain-E-Voting-System
A full‑stack solution for creating and managing elections securely. The backend is a Spring Boot (Java 21) REST API that stores election data in PostgreSQL, uses Redis for real‑time vote tallying, and issues one‑time tokens for secure voting. The static frontend (HTML/JS) is served by Nginx, delivering a clean UI for voters and administrators.
# e‑Voting System

> **A cloud‑native, end‑to‑end electronic voting platform built with Spring Boot, PostgreSQL, Redis, Docker and Kubernetes.**

## Table of Contents
- [Overview](#overview)
- [Tech Stack](#tech-stack)
- [Architecture Diagram](#architecture-diagram)
- [Features](#features)
- [Getting Started (Local)](#getting-started-local)
- [Running with Kubernetes](#running-with-kubernetes)
- [CI / CD (GitHub Actions)](#cicd-github-actions)
- [Project Structure](#project-structure)
- [Usage](#usage)
- [License](#license)

## Overview
The e‑Voting System is a complete web application that enables administrators to create elections and voters to cast votes securely.  
All components are containerized and orchestrated with **Kubernetes** (Docker Desktop), making the solution reproducible and production‑ready.

## Tech Stack
| Layer | Technology |
|-------|------------|
| Backend | Spring Boot 3, Java 21, Maven |
| Frontend | Nginx (static HTML/JS) |
| Database | PostgreSQL 15 |
| Cache | Redis 7 |
| Containerization | Docker Desktop |
| Orchestration | Kubernetes (v1.34) |
| CI/CD | GitHub Actions → GHCR (GitHub Container Registry) |
| Build tools | Docker, Maven, PowerShell scripts |

## Architecture Diagram
![Architecture](./docs/architecture.png)

*Frontend (NGINX) ⇄ Backend (Spring Boot) ⇄ PostgreSQL & Redis – all running in a K8s cluster.*

## Features
- Create/manage elections (candidates, dates, status).  
- Secure vote casting with one‑time tokens.  
- Real‑time tally using Redis cache.  
- Admin dashboard with CSV export of results.  
- Docker‑based reproducible deployment.  
- GitHub Actions workflow that builds & pushes images on every push to `main`.

## Getting Started (Local)

### Prerequisites
- **Docker Desktop** (enable Kubernetes).  
- **PowerShell** (Windows) or any POSIX shell (Linux/macOS).  
- Optional: **Maven** (if you want to rebuild the JAR locally).

### One‑click script
```powershell
# From the repository root
docker build -t evoting-backend:latest ./evoting-backend
docker build -t evoting-frontend:latest ./evoting-frontend
.\tools\kubectl.exe apply -f .\k8s
