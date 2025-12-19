@echo off
echo ===================================================
echo   Starting Universal Smart Hiring Platform... 🚀
echo ===================================================

echo.
echo 1. Checking for Maven (Required for Backend)...
call mvn -version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Maven is NOT installed or not in PATH!
    echo         The Backend Service (Spring Boot) will NOT start.
    echo         Please install Apache Maven: https://maven.apache.org/download.cgi
    echo.
) else (
    echo [OK] Maven found. Starting Backend...
    start "Backend Service" cmd /k "cd backend && mvn spring-boot:run"
)

echo.
echo 2. Starting AI Service (Python)...
echo    (Using 'python -m uvicorn' for better compatibility)
start "AI Service" cmd /k "cd ai_service && python -m uvicorn main:app --reload --port 8000"

echo.
echo 3. Starting Frontend (Next.js)...
start "Frontend App" cmd /k "cd frontend && npm run dev"

echo.
echo ===================================================
echo   Startup Sequence Initiated!
echo ===================================================
echo - Check the new windows for status.
echo - Frontend will be at: http://localhost:3000
echo.
pause
