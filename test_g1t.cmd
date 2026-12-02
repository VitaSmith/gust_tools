@rem This test script performs unpack and repack of G1T textures and
@rem validates that the data matches.
@rem The latest texture test files must first have been cloned into the
@rem %G1T_DIR% folder from https://github.com/VitaSmith/test_g1t.git
@rem
@echo off
setlocal EnableDelayedExpansion
set G1T_DIR=test_g1t
set EXT=g1t
set TST=.test
call build.cmd cmp
call build.cmd %EXT%
if %ERRORLEVEL% neq 0 goto err

set list=^
  type_01_sw^
  type_01_win^
  type_04_win^
  type_08_ps3^
  type_09_ps4^
  type_10_psv^
  type_10_psv_2^
  type_12_psv^
  type_12_psv_2^
  type_21_sw^
  type_3c_3ds^
  type_3d_3ds^
  type_45_3ds^
  type_59_win^
  type_59_win_2^
  type_5b_win^
  type_5b_win_2^
  type_5b_win_3^
  type_5c_win^
  type_5e_win^
  type_5e_win_2^
  type_5f_sw^
  type_5f_win^
  type_5f_win_2^
  type_5f_win_3^
  type_5f_win_4^
  type_60_ps4^
  type_62_ps4^
  type_62_ps4_2^
  type_66_sw

for %%a in (%list%) do (
  if exist %G1T_DIR%\%%a.%EXT%.bak move /y %G1T_DIR%\%%a.%EXT%.bak %G1T_DIR%\%%a.%EXT% >NUL 2>&1
)

for %%a in (%list%) do (
  echo | set /p PrintName=* %%a.%EXT%...
  if exist %G1T_DIR%\%%a.%EXT% (
    gust_%EXT%.exe -y %G1T_DIR%\%%a.%EXT% >%TST% 2>&1
    if !ERRORLEVEL! neq 0 goto err
    gust_%EXT%.exe -y %G1T_DIR%\%%a >%TST% 2>&1
    if !ERRORLEVEL! neq 0 goto err
    gust_cmp.exe %G1T_DIR%\%%a.%EXT% %G1T_DIR%\%%a.%EXT%.bak >%TST% 2>&1
    if !ERRORLEVEL! neq 0 goto err
    echo 	[PASS]
  ) else (
    echo 	[SKIP]
  )
)

echo [ALL TESTS PASSED]
set EXITCODE=0
goto out

:err
echo 	[FAIL]
echo.
echo ----------------------- FAILURE DATA -----------------------
type %TST%
echo ------------------------------------------------------------
set EXITCODE=1

:out
for %%a in (%list%) do (
  if exist %G1T_DIR%\%%a.%EXT%.bak move /y %G1T_DIR%\%%a.%EXT%.bak %G1T_DIR%\%%a.%EXT% >NUL 2>&1
)
del /q %TST% >NUL 2>&1
exit /b %EXITCODE%
