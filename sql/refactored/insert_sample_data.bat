@echo off
REM ============================================================================
REM INSERT SAMPLE DATA - SIMAK Database
REM Insert 5 dummy records per main table for API development
REM ============================================================================

echo.
echo ========================================================================
echo  SIMAK Database - Insert Sample Data
echo ========================================================================
echo.
echo This script will insert dummy data into all 8 services
echo Purpose: API development and testing
echo.

set /p MYSQL_USER="Enter MySQL username (default: root): "
if "%MYSQL_USER%"=="" set MYSQL_USER=root

echo.
echo WARNING: Make sure all 8 databases are already deployed!
echo Press Ctrl+C to cancel, or
pause

echo.
echo Inserting sample data...
echo.

mysql -u %MYSQL_USER% -p < sample_data.sql

if %errorlevel% neq 0 (
    echo.
    echo ERROR: Sample data insertion FAILED!
    echo Check the error message above.
    pause
    exit /b 1
)

echo.
echo ========================================================================
echo  Sample Data Inserted Successfully!
echo ========================================================================
echo.
echo Data inserted:
echo   - HRM Service: 5 dosen, 5 staff
echo   - Student Service: 5 students, 5 registrations, 5 parents, 5 guardians
echo   - Academic Service: 1 academic year, 5 semesters, 5 programs, 5 courses, 5 curriculums, 5 buildings, 5 rooms
echo   - Enrollment Service: 5 KRS periods, 5 enrollments, 5 grades
echo   - MBKM Service: 5 periods, 5 partners, 5 registrations, 5 activities
echo   - LMS Service: 5 RPS, 5 materials, 5 assignments, 5 documents
echo   - Support Service: 5 tickets, 5 banners, 5 API keys, 5 system logs
echo.
echo You can now start developing APIs!
echo.

pause
