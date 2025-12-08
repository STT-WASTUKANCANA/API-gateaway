@echo off
REM ============================================================================
REM ROLLBACK SCRIPT - SIMAK Database Microservices
REM Drops all 8 microservices databases
REM ============================================================================

echo.
echo ========================================================================
echo  SIMAK Database Rollback
echo ========================================================================
echo.
echo WARNING: This will DELETE all 8 microservices databases!
echo.
echo Databases to be removed:
echo   - simak_masterdata
echo   - simak_hrm
echo   - simak_student
echo   - simak_academic
echo   - simak_enrollment
echo   - simak_mbkm
echo   - simak_lms
echo   - simak_support
echo.

set /p CONFIRM="Are you sure you want to continue? (type YES to confirm): "
if not "%CONFIRM%"=="YES" (
    echo Rollback cancelled.
    pause
    exit /b 0
)

echo.
set /p MYSQL_USER="Enter MySQL username (default: root): "
if "%MYSQL_USER%"=="" set MYSQL_USER=root

echo.
echo Starting rollback...
echo.

REM Create rollback SQL
echo DROP DATABASE IF EXISTS simak_masterdata; > rollback.sql
echo DROP DATABASE IF EXISTS simak_hrm; >> rollback.sql
echo DROP DATABASE IF EXISTS simak_student; >> rollback.sql
echo DROP DATABASE IF EXISTS simak_academic; >> rollback.sql
echo DROP DATABASE IF EXISTS simak_enrollment; >> rollback.sql
echo DROP DATABASE IF EXISTS simak_mbkm; >> rollback.sql
echo DROP DATABASE IF EXISTS simak_lms; >> rollback.sql
echo DROP DATABASE IF EXISTS simak_support; >> rollback.sql
echo SELECT 'All databases dropped successfully!' as Status; >> rollback.sql

REM Execute rollback
mysql -u %MYSQL_USER% -p < rollback.sql

if %errorlevel% neq 0 (
    echo ERROR: Rollback FAILED!
    pause
    exit /b 1
)

echo.
echo ========================================================================
echo  Rollback Completed
echo ========================================================================
echo.
echo All 8 microservices databases have been removed.
echo.

REM Cleanup
del rollback.sql

pause
