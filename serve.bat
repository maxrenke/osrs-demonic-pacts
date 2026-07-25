@echo off
cd /d "%~dp0"
set PORT=8080
echo Starting guide at http://localhost:%PORT%
start http://localhost:%PORT%
"C:\Users\m_ren\AppData\Local\Programs\Python\Python313\python.exe" -m http.server %PORT%
