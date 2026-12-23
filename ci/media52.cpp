#include <windows.h>
#include <strmif.h>
#include <uuids.h>
extern "C" __declspec(dllexport) const GUID *graph() { return &CLSID_FilterGraph; }
