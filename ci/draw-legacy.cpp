#include <windows.h>
#include <ddraw.h>
#include <d3d.h>
extern "C" __declspec(dllexport) void *draw() { return (void*)&DirectDrawCreate; }
