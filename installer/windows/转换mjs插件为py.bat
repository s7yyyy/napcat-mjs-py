@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0" || exit /b 1

set "PY=%~dp0.venv\Scripts\python.exe"
if not exist "%PY%" set "PY=python"

set "TARGET=%~1"
if "%TARGET%"=="" (
    echo ==========================================================
    echo   NapCat .mjs 插件转换器（生成 plugins\*.py）
    echo ==========================================================
    echo.
    echo 提示：你可以直接把 .mjs 文件或插件目录拖到本 bat 图标上！
    echo.
    set /p "TARGET=请输入 .mjs 文件或 NapCat 插件文件夹路径: "
)

if "%TARGET%"=="" (
    echo [取消] 未输入路径。
    pause
    exit /b 1
)

"%PY%" "%~dp0scripts\convert_mjs_plugin.py" "%TARGET%"
if errorlevel 1 (
    echo.
    echo [失败] 转换过程出现错误，请检查上方提示。
    pause
    exit /b 1
)

echo.
echo 下一步：
echo 1. 运行一次 4-重启ws-guard.bat（或在 8765 控制台重启 ws-guard）
echo 2. 在 http://127.0.0.1:8765/#plugins 点击「重新扫描插件目录」即可启用/配置
echo.
pause
