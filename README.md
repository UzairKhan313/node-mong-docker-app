# Docker Test App

A Node.js Express application with MongoDB integration, containerized using Docker and Docker Compose. This application provides a simple user management system with a web interface for user registration.

## Features

- RESTful API for user management
- MongoDB database integration
- Docker containerization
- Docker Compose orchestration
- Web interface for user signup
- MongoDB Express admin interface

## Prerequisites

- Docker Desktop installed and running
- Docker Compose (included with Docker Desktop)

## Project Structure

```
docker-testapp/
├── Dockerfile              # Node.js application container definition
├── mongodb.yaml           # Docker Compose configuration
├── server.js              # Express server and API endpoints
├── package.json           # Node.js dependencies
├── public/                # Static web files
│   ├── index.html         # User signup form
│   └── style.css          # Styling
└── README.md              # This file
```

## Environment Variables

Create a `.env` file in the root directory with the following variables:

```env
MONGO_INITDB_ROOT_USERNAME=admin
MONGO_INITDB_ROOT_PASSWORD=qwerty
MONGO_URL=mongodb://admin:qwerty@mongo:27017/
PORT=5050
```

**Note:** The `MONGO_URL` should use the service name `mongo` (as defined in docker-compose) when running in Docker, not `localhost`.

## Getting Started

### Option 1: Using Docker Compose (Recommended)

1. Ensure Docker Desktop is running
2. Create a `.env` file with the environment variables listed above
3. Start all services:

```bash
docker-compose -f mongodb.yaml up --build
```

This will start:
- **MongoDB** on port `27017`
- **Mongo Express** (admin UI) on port `8081`
- **Node.js App** on port `5050`

4. Access the application:
   - Web interface: http://localhost:5050
   - Mongo Express: http://localhost:8081
   - API endpoints: http://localhost:5050/getUsers, http://localhost:5050/addUser

### Option 2: Manual Docker Build

1. Build the Docker image:
```bash
docker build -t nodeapp:1.0 .
```

2. Run MongoDB container:
```bash
docker run -d \
  --name mongo \
  -p 27017:27017 \
  -e MONGO_INITDB_ROOT_USERNAME=admin \
  -e MONGO_INITDB_ROOT_PASSWORD=qwerty \
  mongo:7
```

3. Run the Node.js application container:
```bash
docker run -d \
  --name node_app \
  -p 5050:5050 \
  -e MONGO_URL=mongodb://admin:qwerty@mongo:27017/ \
  -e PORT=5050 \
  --link mongo:mongo \
  nodeapp:1.0
```

## API Endpoints

### GET /getUsers
Retrieves all users from the database.

**Response:** JSON array of user objects

### POST /addUser
Creates a new user in the database.

**Request Body:**
```json
{
  "email": "user@example.com",
  "username": "username",
  "password": "password"
}
```

## Database

- **Database Name:** `node-docker-db`
- **Collection:** `users`
- **MongoDB Version:** 7

## Stopping the Application

To stop all containers:
```bash
docker-compose -f mongodb.yaml down
```

To stop and remove volumes (clears database data):
```bash
docker-compose -f mongodb.yaml down -v
```

## Technologies Used

- **Node.js** - Runtime environment
- **Express** - Web framework
- **MongoDB** - Database
- **Docker** - Containerization
- **Docker Compose** - Container orchestration
