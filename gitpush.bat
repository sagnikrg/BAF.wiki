@echo off
setlocal

:: Prompt for a commit message
set /p commitMessage="Enter a commit message: "

:: Perform Git operations
git add .
git commit -m "%commitMessage%"
git push origin master


echo Changes pushed successfully in GITHUB

:end
endlocal
