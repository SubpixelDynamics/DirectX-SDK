#include <windows.h>
#include <d3d8.h>
extern "C" __declspec(dllexport) IDirect3D8 *create() { return Direct3DCreate8(D3D_SDK_VERSION); }
