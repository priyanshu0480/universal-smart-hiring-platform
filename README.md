# Universal Smart Hiring Platform

A comprehensive hiring platform featuring AI resume parsing, video interviews, coding assessments, and more.

## Prerequisites
- Java 21 (JDK)
- Node.js 18+ & npm
- Python 3.10+
- PostgreSQL (Local or Docker)

## 🚀 How to Run

### 1. Backend (Spring Boot)
The core API service.
```bash
cd backend
# Update application.properties with your DB creds if needed
./mvnw spring-boot:run
```
*Runs on: `http://localhost:8080`*

### 2. AI Service (Python FastAPI)
Microservice for Resume Parsing and Candidate Ranking.
```bash
cd ai_service
pip install -r requirements.txt
uvicorn main:app --reload --port 8000
```
*Runs on: `http://localhost:8000`*

### 3. Frontend (Next.js)
The main user interface.
```bash
cd frontend
npm install
npm run dev
```
*Runs on: `http://localhost:3000`*

## Features
- **HR Dashboard**: Post jobs, manage candidates, view analytics.
- **Interviews**: Real-time video & code synchronization.
- **Assessments**: Create and take MCQ/Coding tests.
- **AI**: Auto-parse resumes and rank candidates.
