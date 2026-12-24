@echo off
title Subhojit Das - Publish Portfolio to Netlify
color 0B

echo =====================================================================
echo        SUBHOJIT DAS - PUBLISH LOCAL CHANGES TO LIVE NETLIFY SITE
echo =====================================================================
echo.

set "PATH=%LOCALAPPDATA%\Programs\nodejs;C:\Program Files\Git\cmd;C:\Program Files\GitHub CLI;%PATH%"
cd /d "%~dp0"

echo [1/4] Syncing project list and video stream links...
node scripts\sync-projects.js
if %errorlevel% neq 0 (
    echo [ERROR] Failed to sync projects.
    pause
    exit /b 1
)

echo.
echo [2/4] Staging new uploads and project edits...
git add data\projects.json src\lib\sample-data.ts public\uploads\

echo.
echo [3/4] Saving commit...
git diff --cached --quiet
if %errorlevel% equ 0 (
    echo No new local changes found to publish.
    pause
    exit /b 0
)
git commit -m "Publish new portfolio uploads to Netlify"

echo.
echo [4/4] Uploading to GitHub (Netlify will auto-deploy in 1-2 minutes)...
git -c http.version=HTTP/1.1 -c http.postBuffer=524288000 push origin main
if %errorlevel% neq 0 (
    echo [ERROR] Push failed. Check your internet connection and try again.
    pause
    exit /b 1
)

echo.
echo =====================================================================
echo  SUCCESS! Your changes are on GitHub.
echo  Netlify will update https://radiant-halva-2a1445.netlify.app/ shortly.
echo =====================================================================
pause
