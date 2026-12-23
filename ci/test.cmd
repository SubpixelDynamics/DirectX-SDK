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
echo directx/2.0
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/2.0" ci\draw-legacy.cpp /Fo"build\dx20.obj" /Fe"build\dx20.dll" "lib/directx/2.0/win32/msvc/ddraw.lib" /link /machine:I386 || goto fail
echo directx/6.0
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/6.0" ci\draw-legacy.cpp /Fo"build\dx60.obj" /Fe"build\dx60.dll" "lib/directx/6.0/win32/msvc/ddraw.lib" /link /machine:I386 || goto fail
echo directx/8.0
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/8.0" ci\d3d8.cpp /Fo"build\dx80.obj" /Fe"build\dx80.dll" "lib/directx/8.0/win32/msvc/d3d8.lib" /link /machine:I386 || goto fail
echo directx/8.1
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/8.1" ci\d3d8.cpp /Fo"build\dx81.obj" /Fe"build\dx81.dll" "lib/directx/8.1/win32/msvc/d3d8.lib" /link /machine:I386 || goto fail
echo directx/8.1b
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx/8.1b" ci\d3d8.cpp /Fo"build\dx81b.obj" /Fe"build\dx81b.dll" "lib/directx/8.1b/win32/msvc/d3d8.lib" /link /machine:I386 || goto fail
echo directx-media/5.2b
cl /nologo /LD /ML /O2 /DWIN32 /I"include/directx-media/5.2b" ci\media52.cpp /Fo"build\dx52b.obj" /Fe"build\dx52b.dll" "lib/directx-media/5.2b/win32/msvc/strmiids.lib" /link /machine:I386 || goto fail
popd
exit /b 0
:fail
popd
exit /b 1
