@echo off
REM ============================================================================
REM DEPLOYMENT SCRIPT - SIMAK Database Microservices
REM Executes all 8 service SQL scripts in correct order
REM ============================================================================

echo.
echo ========================================================================
echo  SIMAK Database Deployment - Microservices Architecture
echo ========================================================================
echo.

REM Set MySQL credentials
set /p MYSQL_USER="Enter MySQL username (default: root): "
if "%MYSQL_USER%"=="" set MYSQL_USER=root

echo.
echo Starting deployment...
echo.

REM ============================================================================
REM SERVICE 1: MASTER DATA SERVICE
REM ============================================================================
echo [1/8] Deploying Master Data Service...
mysql -u %MYSQL_USER% -p < 01_master_data_service.sql
if %errorlevel% neq 0 (
    echo ERROR: Master Data Service deployment FAILED!
    echo Check the error message above.
    pause
    exit /b 1
) else (
    echo SUCCESS: Master Data Service deployed!
)
echo.

REM ============================================================================
REM SERVICE 2: HRM SERVICE
REM ============================================================================
echo [2/8] Deploying HRM Service...
mysql -u %MYSQL_USER% -p < 02_hrm_service.sql
if %errorlevel% neq 0 (
    echo ERROR: HRM Service deployment FAILED!
    echo Check the error message above.
    pause
    exit /b 1
) else (
    echo SUCCESS: HRM Service deployed!
)
echo.

REM ============================================================================
REM SERVICE 3: STUDENT SERVICE
REM ============================================================================
echo [3/8] Deploying Student Service...
mysql -u %MYSQL_USER% -p < 03_student_service.sql
if %errorlevel% neq 0 (
    echo ERROR: Student Service deployment FAILED!
    echo Check the error message above.
    pause
    exit /b 1
) else (
    echo SUCCESS: Student Service deployed!
)
echo.

REM ============================================================================
REM SERVICE 4: ACADEMIC SERVICE
REM ============================================================================
echo [4/8] Deploying Academic Service...
mysql -u %MYSQL_USER% -p < 04_academic_service.sql
if %errorlevel% neq 0 (
    echo ERROR: Academic Service deployment FAILED!
    echo Check the error message above.
    pause
    exit /b 1
) else (
    echo SUCCESS: Academic Service deployed!
)
echo.

REM ============================================================================
REM SERVICE 5: ENROLLMENT SERVICE
REM ============================================================================
echo [5/8] Deploying Enrollment Service...
mysql -u %MYSQL_USER% -p < 05_enrollment_service.sql
if %errorlevel% neq 0 (
    echo ERROR: Enrollment Service deployment FAILED!
    echo Check the error message above.
    pause
    exit /b 1
) else (
    echo SUCCESS: Enrollment Service deployed!
)
echo.

REM ============================================================================
REM SERVICE 6: MBKM SERVICE
REM ============================================================================
echo [6/8] Deploying MBKM Service...
mysql -u %MYSQL_USER% -p < 06_mbkm_service.sql
if %errorlevel% neq 0 (
    echo ERROR: MBKM Service deployment FAILED!
    echo Check the error message above.
    pause
    exit /b 1
) else (
    echo SUCCESS: MBKM Service deployed!
)
echo.

REM ============================================================================
REM SERVICE 7: LMS SERVICE
REM ============================================================================
echo [7/8] Deploying LMS Service...
mysql -u %MYSQL_USER% -p < 07_lms_service.sql
if %errorlevel% neq 0 (
    echo ERROR: LMS Service deployment FAILED!
    echo Check the error message above.
    pause
    exit /b 1
) else (
    echo SUCCESS: LMS Service deployed!
)
echo.

REM ============================================================================
REM SERVICE 8: SUPPORT SERVICE
REM ============================================================================
echo [8/8] Deploying Support Service...
mysql -u %MYSQL_USER% -p < 08_support_service.sql
if %errorlevel% neq 0 (
    echo ERROR: Support Service deployment FAILED!
    echo Check the error message above.
    pause
    exit /b 1
) else (
    echo SUCCESS: Support Service deployed!
)
echo.

REM ============================================================================
REM VERIFICATION
REM ============================================================================
echo.
echo ========================================================================
echo  Deployment Completed!
echo ========================================================================
echo.
echo Verifying databases...
echo.

mysql -u %MYSQL_USER% -p -e "SHOW DATABASES LIKE 'simak_%%';"

echo.
echo ========================================================================
echo  All 8 services deployed successfully!
echo ========================================================================
echo.
echo Created databases:
echo   1. simak_masterdata  - Master Data Service (19 tables)
echo   2. simak_hrm         - Human Resource Management (13 tables)
echo   3. simak_student     - Student Service (13 tables)
echo   4. simak_academic    - Academic Service (21 tables)
echo   5. simak_enrollment  - Enrollment Service (10 tables)
echo   6. simak_mbkm        - MBKM Service (12 tables)
echo   7. simak_lms         - Learning Management System (12 tables)
echo   8. simak_support     - Support Service (15 tables)
echo.
echo Total: 115 tables across 8 microservices
echo.

pause
