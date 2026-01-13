# quiz-app


## Installation
1. Clone the repository:
```bash
git clone https://github.com/TristanRenard/rendu-docker
```

```bash
cd rendu-docker
cp .env.example .env
```

2. Set up environment variables:
Edit the `.env` file to configure your database settings and other environment variables as needed.

3. Build and start the Docker containers:
```bash
docker-compose up --build -d
```

4. Access the application:
Open your web browser and navigate to `http://localhost:8087` to access the quiz
The API will be available at `http://localhost:3007/`
PostgreSQL database will be running on port `5432`


## Stop the application
To stop the application and remove the containers, run:
```bash
docker-compose down
```

## Public repository
[parlabarbedemerlin/quiz-frontend](https://hub.docker.com/r/parlabarbedemerlin/quiz-frontend)
[parlabarbedemerlin/quiz-backend](https://hub.docker.com/r/parlabarbedemerlin/quiz-backend)
[parlabarbedemerlin/quiz-database](https://hub.docker.com/r/parlabarbedemerlin/quiz-database)

