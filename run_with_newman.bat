@echo off
echo Running Postman Collection with Newman...
echo.

REM Check if Newman is installed
newman --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Newman is not installed. Installing Newman...
    npm install -g newman
)

echo.
echo Running the merged collection...
newman run merged_collection_for_newman.json --reporters cli,html --reporter-html-export report_newman.html

echo.
echo Test run completed! Check report_newman.html for detailed results.
pause 