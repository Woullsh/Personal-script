@echo off
setlocal enabledelayedexpansion

set "SOURCE_DIR=E:\SteamLibrary\steamapps\workshop\content\108600"
set "TARGET_DIR=C:\Users\Lenovo\Desktop\mod"

REM 创建目标文件夹
if not exist "%TARGET_DIR%" mkdir "%TARGET_DIR%"

set folder_count=0
set file_count=0

echo 开始处理: %SOURCE_DIR%

REM 遍历第一层子文件夹
for /d %%a in ("%SOURCE_DIR%\*") do (
    echo 处理第一层文件夹: %%~nxa
    
    REM 遍历第二层子文件夹
    for /d %%b in ("%%a\*") do (
        echo   处理第二层文件夹: %%~nxb
        
        REM 遍历第三层子文件夹
        for /d %%c in ("%%b\*") do (
            echo     处理第三层文件夹: %%~nxc
            
            set "target_folder=%TARGET_DIR%\%%~nxc"
            
            REM 检查目标文件夹是否已存在
            if exist "!target_folder!" (
                echo       跳过已存在文件夹: %%~nxc
            ) else (
                REM 复制文件夹
                xcopy "%%c" "!target_folder!\" /E /I /Y >nul
                if !errorlevel! equ 0 (
                    echo       复制文件夹: %%~nxc
                    set /a folder_count+=1
                    
                    REM 计算文件数量
                    for /f %%d in ('dir "%%c" /a-d /s ^| find "File(s)"') do set /a file_count+=%%d
                ) else (
                    echo       错误: 无法复制文件夹 %%~nxc
                )
            )
        )
    )
)

echo.
echo 完成!
echo 复制了 %folder_count% 个第三层文件夹
echo 复制了 %file_count% 个文件
pause