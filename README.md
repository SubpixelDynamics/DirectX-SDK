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
| directx/2.0 | [`include/directx/2.0`](include/directx/2.0/) | [`lib/directx/2.0/win32/msvc`](lib/directx/2.0/win32/msvc/)<br>[`lib/directx/2.0/win32/watcom`](lib/directx/2.0/win32/watcom/) |
| directx/6.0 | [`include/directx/6.0`](include/directx/6.0/) | [`lib/directx/6.0/win16/omf`](lib/directx/6.0/win16/omf/)<br>[`lib/directx/6.0/win32/borland`](lib/directx/6.0/win32/borland/)<br>[`lib/directx/6.0/win32/msvc`](lib/directx/6.0/win32/msvc/) |
| directx/8.0 | [`include/directx/8.0`](include/directx/8.0/) | [`lib/directx/8.0/win32/msvc`](lib/directx/8.0/win32/msvc/) |
| directx/8.1 | [`include/directx/8.1`](include/directx/8.1/) | [`lib/directx/8.1/win32/msvc`](lib/directx/8.1/win32/msvc/) |
| directx/8.1b | [`include/directx/8.1b`](include/directx/8.1b/) | [`lib/directx/8.1b/win32/msvc`](lib/directx/8.1b/win32/msvc/) |
| directx-media/5.2b | [`include/directx-media/5.2b`](include/directx-media/5.2b/) | [`lib/directx-media/5.2b/win32/msvc`](lib/directx-media/5.2b/win32/msvc/) |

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

## Additional Win32 releases and DirectX Media

The SDKs are isolated by distribution. The 2.0 LBW files use Watcom 32-bit OMF. The 6.0 disc also contains Borland libraries and a separate 16-bit DirectDraw library. DirectX Media 5.2b comes from the same disc under Extras/DXMedia/DXM 5.2 SDK/X86/DXMSDK. Its headers include a separate DDRAW.H, so scope the include path to the project.

The 8.1 and 8.1b packages have byte-identical include and library trees (176 files per release). The separate directories preserve provenance. Their installers and runtime files are outside the repository.

VC6 probes link DirectDrawCreate with 2.0 and 6.0, CLSID_FilterGraph with DirectX Media 5.2b and Direct3DCreate8 with all three 8.x packages. These checks do not load the runtimes.

- [DIRECTX2.rar](https://archive.org/details/directx2sdk) · SHA-256 `94a2baa74e28f78a0897a3307fe061d8bffbc5bd57f698e601177cd4d4735834`
- [Dx6SDK.iso](https://archive.org/details/dx-6-sdk) · SHA-256 `f592938992031fd0e68ecd34211b0c14f902ac3b346a50720ba16b3e12245abe`
- [dx8sdk.exe](https://archive.org/details/dx8sdk) · SHA-256 `719f8fe4f02af5f435aac4a90bf9ef958210e6bd1d1e9715f26d13b10a73cb6c`
- [dx81sdk_full.exe](https://archive.org/details/dx81sdk_full) · SHA-256 `73f6791e0ae7f8a1d74f71d8ebe517a79c0cbf03fd344424696fd7a3816d2d02`
- [DX81b_SDK.exe](https://archive.org/details/dx81b_sdk) · SHA-256 `17dd363ad7bcb6dc248e921fb89b9036146dae0cb4a381e0d67c9a6c51a8c1dc`
