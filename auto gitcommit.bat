@echo off
ECHO Starting auto-deploy to Vercel...

REM Đảm bảo chạy lệnh trong thư mục chứa file .bat này
cd /d "%~dp0"

REM Kiem tra va khoi tao lai .git (neu bi mat)
git init

REM Kiem tra remote neu can (chi can lan dau, sau do co the xoa dong nay)
REM git remote add origin https://github.com/vhddkny01/sitetest.git

REM Them tat ca cac file da thay doi (tu Simply Static)
git add .

REM Tao commit voi ngay/gio hien tai
git commit -m "Auto-update content: %date% %time%"

REM Day len GitHub (va kich hoat Vercel deploy)
git push origin master
    
ECHO Deployment process initiated on Vercel!
pause