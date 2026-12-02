@echo off
setlocal EnableDelayedExpansion
if not defined VSCMD_VER (
  for /f "usebackq delims=" %%i in (`"%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe" -latest -property installationPath`) do set "VSPATH=%%i"
  call "!VSPATH!\Common7\Tools\VsDevCmd.bat" -arch=amd64 -host_arch=amd64 -no_logo || exit /b 1
)
cd /d "%~dp0"

set CL=/nologo /errorReport:none /Ox /Gm- /GF /GS- /MP /MT /W4 /WX /wd4200 /wd4204 /wd4214 /wd4324 /wd4996 /D_UNICODE /D_CRT_SECURE_NO_DEPRECATE /UNDEBUG
set LINK=/errorReport:none /INCREMENTAL:NO

if not "%1"=="" goto %1

:pak
set APP_NAME=gust_pak
cl.exe %APP_NAME%.c util.c parson.c /Fe%APP_NAME%.exe
if %ERRORLEVEL% neq 0 goto out
echo =^> %APP_NAME%.exe
echo.
if not "%1"=="" goto out

:lxr
set APP_NAME=gust_elixir
cl.exe %APP_NAME%.c util.c parson.c miniz_tinfl.c miniz_tdef.c /Fe%APP_NAME%
if %ERRORLEVEL% neq 0 goto out
echo =^> %APP_NAME%
echo.
if not "%1"=="" goto out

:g1t
set APP_NAME=gust_g1t
cl.exe %APP_NAME%.c util.c parson.c /Fe%APP_NAME%
if %ERRORLEVEL% neq 0 goto out
echo =^> %APP_NAME%
echo.
if not "%1"=="" goto out

:enc
set APP_NAME=gust_enc
cl.exe %APP_NAME%.c util.c parson.c /Fe%APP_NAME%.exe
if %ERRORLEVEL% neq 0 goto out
echo =^> %APP_NAME%.exe
echo.
if not "%1"=="" goto out

:ebm
set APP_NAME=gust_ebm
cl.exe %APP_NAME%.c util.c parson.c /Fe%APP_NAME%.exe
if %ERRORLEVEL% neq 0 goto out
echo =^> %APP_NAME%.exe
echo.
if not "%1"=="" goto out

:gmpk
set APP_NAME=gust_gmpk
cl.exe %APP_NAME%.c util.c parson.c /Fe%APP_NAME%.exe
if %ERRORLEVEL% neq 0 goto out
echo =^> %APP_NAME%.exe
echo.
if not "%1"=="" goto out

:cmp
set APP_NAME=gust_cmp
cl.exe %APP_NAME%.c util.c /Fe%APP_NAME%.exe
if %ERRORLEVEL% neq 0 goto out
echo =^> %APP_NAME%.exe
echo.
if not "%1"=="" goto out

:out
endlocal
if %ERRORLEVEL% neq 0 (
  if /i not "%GITHUB_ACTIONS%"=="true" pause
  exit /b %ERRORLEVEL%
)
