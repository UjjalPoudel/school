@echo off
REM Liverpool School - Quick Vercel Deployment
REM This script helps deploy your website to Vercel

echo.
echo ========================================
echo Liverpool Secondary School Deployment
echo ========================================
echo.

REM Check if git is installed
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo Error: Git is not installed. Please install Git from https://git-scm.com/
    pause
    exit /b 1
)

REM Check if vercel CLI is installed
where vercel >nul 2>nul
if %errorlevel% neq 0 (
    echo Vercel CLI not found. Installing...
    npm install -g vercel
    if %errorlevel% neq 0 (
        echo Error: Failed to install Vercel CLI
        echo Please install Node.js from https://nodejs.org/
        pause
        exit /b 1
    )
)

echo.
echo Starting deployment to Vercel...
echo.

REM Deploy to Vercel
vercel --prod

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo SUCCESS! Your website is now live!
    echo ========================================
    echo.
    echo Your site URL will be displayed above.
    echo.
) else (
    echo.
    echo Deployment failed. Please try again.
    echo.
)

pause
