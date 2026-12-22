@echo off
setlocal
pushd "%~dp0.." || exit /b 1
call "..\VC6-SP6\activate.cmd" || goto fail
if not exist build mkdir build
echo directx/3.0/win32/msvc
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/3.0" ci\probe0.cpp /Fo"build\probe0.obj" /Fe"build\probe0.dll" "lib/directx/3.0/win32/msvc/ddraw.lib" /link /machine:I386 || goto fail
echo directx/3.0a/win32/msvc
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/3.0a" ci\probe1.cpp /Fo"build\probe1.obj" /Fe"build\probe1.dll" "lib/directx/3.0a/win32/msvc/ddraw.lib" /link /machine:I386 || goto fail
echo directx/5.0/win32/msvc
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/5.0" ci\probe2.cpp /Fo"build\probe2.obj" /Fe"build\probe2.dll" "lib/directx/5.0/win32/msvc/ddraw.lib" /link /machine:I386 || goto fail
echo directx/6.1/win32/msvc
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/6.1" ci\probe3.cpp /Fo"build\probe3.obj" /Fe"build\probe3.dll" "lib/directx/6.1/win32/msvc/ddraw.lib" /link /machine:I386 || goto fail
echo directx/7.0/win32/msvc
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/7.0" ci\probe4.cpp /Fo"build\probe4.obj" /Fe"build\probe4.dll" "lib/directx/7.0/win32/msvc/ddraw.lib" /link /machine:I386 || goto fail
popd
exit /b 0
:fail
popd
exit /b 1
