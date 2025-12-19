# Deployment Guide (Free Tier)

You can deploy this project for free using **Vercel** (Frontend) and **Render** (Backend, AI, DB).

## 1. Database (PostgreSQL)
1.  Go to [Neon.tech](https://neon.tech) (Free Postgres) or [Render.com](https://render.com).
2.  Create a new **PostgreSQL** database.
3.  Copy the `Internal Database URL` (looks like `postgres://user:pass@host/db`).

## 2. Backend (Spring Boot)
1.  Create a GitHub repository and push your code.
2.  Go to [Render.com](https://render.com).
3.  New **Web Service** -> Connect your GitHub repo.
4.  Root Directory: `backend`.
5.  Runtime: **Docker**.
6.  **Environment Variables**:
    - `SPRING_DATASOURCE_URL`: `jdbc:postgresql://<your-db-host>/<db-name>`
    - `SPRING_DATASOURCE_USERNAME`: `<your-db-user>`
    - `SPRING_DATASOURCE_PASSWORD`: `<your-db-pass>`
    - `AI_SERVICE_URL`: The URL of your AI Service (see step 3).

## 3. AI Service (Python)
1.  Go to [Render.com](https://render.com).
2.  New **Web Service** -> Connect GitHub repo.
3.  Root Directory: `ai_service`.
4.  Runtime: **Docker**.

## 4. Frontend (Next.js)
1.  Go to [Vercel.com](https://vercel.com).
2.  **Add New Project** -> Connect GitHub repo.
3.  Root Directory: `frontend`.
4.  **Environment Variables**:
    - `NEXT_PUBLIC_API_URL`: The URL of your Backend Service (from step 2).
    - `NEXT_PUBLIC_AI_URL`: The URL of your AI Service (from step 3).

## Important Config Changes
Before deploying, ensure your `frontend/src/lib/api.ts` (or similar) uses the environment variables instead of `localhost`.
