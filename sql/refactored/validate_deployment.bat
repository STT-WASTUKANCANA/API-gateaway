@echo off
REM ============================================================================
REM VALIDATION SCRIPT - SIMAK Database Microservices
REM Validates all 8 databases after deployment
REM ============================================================================

echo.
echo ========================================================================
echo  SIMAK Database Validation
echo ========================================================================
echo.

set /p MYSQL_USER="Enter MySQL username (default: root): "
if "%MYSQL_USER%"=="" set MYSQL_USER=root

echo.
echo Running validation checks...
echo.

REM Create temporary SQL file for validation
echo -- ========================================================================== > validation_queries.sql
echo -- SIMAK DATABASE VALIDATION >> validation_queries.sql
echo -- ========================================================================== >> validation_queries.sql
echo. >> validation_queries.sql
echo -- Check all databases exist >> validation_queries.sql
echo SELECT '1. Database Existence Check' as Test; >> validation_queries.sql
echo SHOW DATABASES LIKE 'simak_%%'; >> validation_queries.sql
echo. >> validation_queries.sql
echo -- Count tables per database >> validation_queries.sql
echo SELECT '2. Table Count Check' as Test; >> validation_queries.sql
echo SELECT 'simak_masterdata' as database_name, COUNT(*) as table_count FROM information_schema.tables WHERE table_schema = 'simak_masterdata' >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'simak_hrm', COUNT(*) FROM information_schema.tables WHERE table_schema = 'simak_hrm' >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'simak_student', COUNT(*) FROM information_schema.tables WHERE table_schema = 'simak_student' >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'simak_academic', COUNT(*) FROM information_schema.tables WHERE table_schema = 'simak_academic' >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'simak_enrollment', COUNT(*) FROM information_schema.tables WHERE table_schema = 'simak_enrollment' >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'simak_mbkm', COUNT(*) FROM information_schema.tables WHERE table_schema = 'simak_mbkm' >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'simak_lms', COUNT(*) FROM information_schema.tables WHERE table_schema = 'simak_lms' >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'simak_support', COUNT(*) FROM information_schema.tables WHERE table_schema = 'simak_support'; >> validation_queries.sql
echo. >> validation_queries.sql
echo -- Check reference tables data >> validation_queries.sql
echo SELECT '3. Reference Data Check' as Test; >> validation_queries.sql
echo SELECT 'ref_agama' as table_name, COUNT(*) as record_count FROM simak_masterdata.ref_agama >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'ref_pekerjaan', COUNT(*) FROM simak_masterdata.ref_pekerjaan >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'ref_status_mahasiswa', COUNT(*) FROM simak_student.ref_status_mahasiswa >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'ref_mbkm_categories', COUNT(*) FROM simak_mbkm.ref_mbkm_categories >> validation_queries.sql
echo UNION ALL >> validation_queries.sql
echo SELECT 'ref_issue_categories', COUNT(*) FROM simak_support.ref_issue_categories; >> validation_queries.sql
echo. >> validation_queries.sql
echo -- Check views created >> validation_queries.sql
echo SELECT '4. Views Check' as Test; >> validation_queries.sql
echo SELECT table_schema as database_name, COUNT(*) as view_count >> validation_queries.sql
echo FROM information_schema.views >> validation_queries.sql
echo WHERE table_schema LIKE 'simak_%%' >> validation_queries.sql
echo GROUP BY table_schema; >> validation_queries.sql
echo. >> validation_queries.sql
echo -- Check stored procedures >> validation_queries.sql
echo SELECT '5. Stored Procedures Check' as Test; >> validation_queries.sql
echo SELECT routine_schema as database_name, COUNT(*) as procedure_count >> validation_queries.sql
echo FROM information_schema.routines >> validation_queries.sql
echo WHERE routine_schema LIKE 'simak_%%' AND routine_type = 'PROCEDURE' >> validation_queries.sql
echo GROUP BY routine_schema; >> validation_queries.sql
echo. >> validation_queries.sql
echo -- Check functions >> validation_queries.sql
echo SELECT '6. Functions Check' as Test; >> validation_queries.sql
echo SELECT routine_schema as database_name, COUNT(*) as function_count >> validation_queries.sql
echo FROM information_schema.routines >> validation_queries.sql
echo WHERE routine_schema LIKE 'simak_%%' AND routine_type = 'FUNCTION' >> validation_queries.sql
echo GROUP BY routine_schema; >> validation_queries.sql
echo. >> validation_queries.sql
echo -- Check triggers >> validation_queries.sql
echo SELECT '7. Triggers Check' as Test; >> validation_queries.sql
echo SELECT trigger_schema as database_name, COUNT(*) as trigger_count >> validation_queries.sql
echo FROM information_schema.triggers >> validation_queries.sql
echo WHERE trigger_schema LIKE 'simak_%%' >> validation_queries.sql
echo GROUP BY trigger_schema; >> validation_queries.sql

REM Execute validation
mysql -u %MYSQL_USER% -p -t < validation_queries.sql

echo.
echo ========================================================================
echo  Validation Summary
echo ========================================================================
echo.
echo Expected counts:
echo   - Databases: 8
echo   - Total Tables: 115
echo   - Total Views: ~28
echo   - Total Procedures: ~28
echo   - Total Functions: ~13
echo   - Total Triggers: ~24
echo.
echo If the counts match, deployment is successful!
echo.

REM Cleanup
del validation_queries.sql

pause
