# GenieACS Docker Stack

A lightweight, multi-container Docker deployment for GenieACS (TR-069 Auto Configuration Server) powered by Alpine Linux and MongoDB.

## Description

This repository provides a containerized setup for [GenieACS](https://genieacs.com/) version 1.2.16 using Docker and Docker Compose. It packages all core GenieACS microservices (`cwmp`, `ui`, `nbi`, and `fs`) into optimized, non-root Alpine containers running under `tini` as an init process to ensure proper signal handling and zombie process reaping.

## Getting Started

### Prerequisites

* **Docker Engine** v20.10+
* **Docker Compose** v2.0+

### Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/medajlassi/genieacs.git
cd genieacs
```

### 2. Configure Environment Variables

```bash
cp .env-example .env
```

### 3. Build and Start the Stack

```bash
docker compose up -d --build
```

### 4. Verify Running Services

```bash
docker compose ps
```

Access the Web UI at: `http://<your-server-ip>:3000`

## Environment Variables

GenieACS relies on environment variables for configuring its core services, database connection, and security settings. 

All environment variables can be defined inside your local `.env` file (copied from `.env-example`). Docker Compose will automatically inject these variables into all GenieACS containers at startup.

### Configuration Reference

You can pass any supported GenieACS configuration options through the `.env` file. For a complete and up-to-date list of available parameters and their default values, refer to the official documentation:

**[GenieACS Environment Variables Documentation](https://docs.genieacs.com/en/latest/environment-variables.html#environment-variables)**

### Common Example Variables

```env
# MongoDB Connection String
GENIEACS_MONGODB_CONNECTION_URL=mongodb://mongo:27017/genieacs

# Directory from which to look up extension scripts.
GENIEACS_EXT_DIR=/opt/genieacs/ext

# UI Authentication / Security (Optional)
GENIEACS_UI_JWT_SECRET=your_secret_key_here
```

## Security Features
* **Non-Root Execution:** The application process runs under UID/GID 1000 (genieacs).
* **Zombie Process Handling:** tini is configured as the entrypoint process.
* **Minimal Base:** Built on Alpine Linux to maintain a minimal attack surface.

