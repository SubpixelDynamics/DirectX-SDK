# DirectX SDK

Win32 DirectX headers and libraries. Keep each release separate and put its include path ahead of the compiler's bundled headers. Borland libraries are in a separate directory.

## Build paths

Use the same API and version under `include/` and `lib/`. Paths below are relative to this checkout. Select one library directory for the target platform and ABI.

| API and release | Headers | Libraries |
| --- | --- | --- |
| directx/3.0 | [`include/directx/3.0`](include/directx/3.0/) | [`lib/directx/3.0/win32/msvc`](lib/directx/3.0/win32/msvc/) |
| directx/3.0a | [`include/directx/3.0a`](include/directx/3.0a/) | [`lib/directx/3.0a/win32/msvc`](lib/directx/3.0a/win32/msvc/) |
| directx/5.0 | [`include/directx/5.0`](include/directx/5.0/) | [`lib/directx/5.0/win32/borland`](lib/directx/5.0/win32/borland/)<br>[`lib/directx/5.0/win32/msvc`](lib/directx/5.0/win32/msvc/) |
| directx/6.1 | [`include/directx/6.1`](include/directx/6.1/) | [`lib/directx/6.1/win32/borland`](lib/directx/6.1/win32/borland/)<br>[`lib/directx/6.1/win32/msvc`](lib/directx/6.1/win32/msvc/) |
| directx/7.0 | [`include/directx/7.0`](include/directx/7.0/) | [`lib/directx/7.0/win32/borland`](lib/directx/7.0/win32/borland/)<br>[`lib/directx/7.0/win32/msvc`](lib/directx/7.0/win32/msvc/) |

## Local build check

With VC6-SP6 checked out alongside this repository, run `ci\test.cmd` in a Windows command prompt. It compiles and links Win32 probes without loading them. The probes cover `directx/3.0/win32/msvc`, `directx/3.0a/win32/msvc`, `directx/5.0/win32/msvc`, `directx/6.1/win32/msvc`, `directx/7.0/win32/msvc`. DOS and hardware behavior are untested.

## Verification

Keep this repository private. Run `python ci/verify.py` to check the dependency files against `files.sha256`. Pushes to main run the same integrity check without uploading artifacts. Original distributions stay outside this repository.

## Sources

- [DIRECTX3.rar](https://archive.org/details/directx3sdk) · SHA-256 `fd61f23a3cb26a106a80e49c7b96181f990706e4cd5a3f49d93fd5d68f5cdfef`
- [dx61sdkimage.exe](https://archive.org/details/dx61sdkimage) · SHA-256 `4ce3b6737683cb2ee4a59edd1fbc25f73691acdaa3d5b80d7135d2c0b5dd39b1`
- [DirectX5SDK.iso](https://archive.org/details/ms-dx5-sdk) · SHA-256 `32f6e5e2816b52a1178ff7a83771193014050511ebde11aa025cd092552191e0`
- [DIRECTX3A.EXE](https://archive.org/details/directx3asdk) · SHA-256 `12d318a8017e893fa2f7b522760c90dfc2d3201f9ea1959848107f465b35c825`
- [Dx7.iso](https://archive.org/details/ms-dx70-sdk) · SHA-256 `377d48b9cb8f06a10bcfbaa83ba63a61bce90ee1af41417a46c6ee272c210548`
