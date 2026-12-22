<!--
SPDX-FileCopyrightText: 2026 Mohammad Amin Mavaddat
SPDX-License-Identifier: GPL-2.0-or-later
-->

# AminPS5 bootstrap

AminPS5 is a personal development fork of [SharpEmu](https://github.com/sharpemu/sharpemu), an experimental PlayStation 5 emulator for Windows and Linux.

## Repository

- Fork: https://github.com/mohammadaminmavaddat1-stack/AminPS5
- Upstream: https://github.com/sharpemu/sharpemu
- Local checkout: `D:\AminPS5\source`
- Working branch: `aminps5/bootstrap`
- `origin`: AminPS5 fork
- `upstream`: original SharpEmu repository

Keep upstream history and attribution intact. Do not replace upstream copyright notices or remove license files.

## License and legal boundaries

The upstream repository identifies its code as GPL-2.0-or-later and includes the GNU GPL v2 license text. Changes distributed as part of this fork must comply with the applicable GPL terms and retain required notices.

This repository must not include copyrighted PlayStation firmware, encryption keys, game images, or other proprietary console files. Testing must use files the user is legally entitled to use. Do not add download links or automated acquisition for proprietary firmware or games.

## Windows development environment

- Windows x64
- Git 2.55.0
- GitHub CLI 2.102.0
- .NET SDK 10.0.405
- NVIDIA GeForce RTX 3050 Laptop GPU, driver 621.47, 4 GB VRAM
- Windows Vulkan loader present

The upstream repository pins .NET SDK 10.0.103 in `global.json` with `latestFeature` roll-forward. The installed 10.0.405 SDK is accepted by that policy.

CMake and Ninja are not part of the initial build path: SharpEmu is a C#/.NET solution. Do not install extra native build tools unless a documented dependency requires them.

## Windows baseline commands

Run from the repository root:

```powershell
dotnet restore SharpEmu.slnx -p:RuntimeIdentifiers=win-x64 -p:NuGetAudit=false
dotnet build SharpEmu.slnx --configuration Release --no-restore -p:RuntimeIdentifiers=win-x64 -p:NuGetAudit=false -p:SharpEmuDemoTag=
dotnet test SharpEmu.slnx --configuration Release --no-build --no-restore -p:RuntimeIdentifiers=win-x64 -p:NuGetAudit=false -p:SharpEmuDemoTag=
```

The Windows-only runtime identifier avoids restoring Linux runtime packs on this Windows development machine. The empty `SharpEmuDemoTag` skips the optional upstream demo package download during this baseline build.

## Verified baseline

- NuGet restore: successful for the solution.
- Release build: successful, 0 errors, 12 warnings.
- SourceGenerators tests: 36 passed, 0 skipped.
- ShaderCompiler tests: 2,658 passed, 1 skipped.
- Libs tests: 11,827 passed, 89 skipped.
- Total: 14,521 passed, 90 skipped, 0 failed.

Skipped tests are upstream-declared skips, including tests requiring optional fixtures or native/device paths. No commercial game boot or gameplay test has been performed.

## Scope of the bootstrap

This initial fork setup does not change emulator behavior. The unmodified upstream solution now has a verified Windows build and automated-test baseline. Any later code change should be narrow, reviewed against upstream conventions, and accompanied by tests where behavior changes.
