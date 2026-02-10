@echo off  

chcp 65001

setlocal enabledelayedexpansion  
  
:start  
cls  

echo 1. Сложение (+)  
echo 2. Вычитание (-)  
echo 3. Умножение (*)  
echo 4. Деление (/)  
echo 5. Выход  
choice /c 12345 /n  
if errorlevel 5 goto exit  
  
set /p num1=Введите первое число:   
set /p num2=Введите второе число:   
  
if %errorlevel%==1 (  
    set /a result=%num1% + %num2%  
) else if %errorlevel%==2 (  
    set /a result=%num1% - %num2%  
) else if %errorlevel%==3 (  
    set /a result=%num1% * %num2%  
) else if %errorlevel%==4 (  
    set /a result=%num1% / %num2%  
)  
  
echo Результат: %result%  
  
timeout 2 >nul  
goto start  
  
:exit  
exit /b  
