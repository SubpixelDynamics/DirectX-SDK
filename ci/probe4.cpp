#include <windows.h>
#include <ddraw.h>
#include <d3d.h>
// Retain references to the vendor API without loading the probe.
extern "C" __declspec(dllexport) void *probe0() { return (void*)&DirectDrawCreate; }
