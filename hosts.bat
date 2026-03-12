@echo off
echo ===============================
echo  Feishu Hosts Modify Script
echo ===============================

:: 检查管理员权限
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo 请右键以管理员身份运行此脚本！
    pause
    exit
)

set hostfile=%SystemRoot%\System32\drivers\etc\hosts
set backup=%SystemRoot%\System32\drivers\etc\hosts.bak

echo 备份 hosts 文件...
copy %hostfile% %backup% >nul

echo 写入 hosts 记录...

echo 71.18.1.161 li.feishu.cn >> %hostfile%
echo 71.18.1.161 accounts.feishu.cn >> %hostfile%

echo 刷新DNS缓存...
ipconfig /flushdns

echo.
echo 修改完成！
pause