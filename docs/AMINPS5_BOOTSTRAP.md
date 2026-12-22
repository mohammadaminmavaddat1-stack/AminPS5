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

The upstream repository pins its .NET SDK in `global.json` (currently 10.0.103 with `latestFeature` roll-forward). Install a compatible .NET 10 SDK before building.

Required baseline tools:
- Windows x64
- Git
- GitHub CLI (`gh`) authenticated to the account that owns the fork
- .NET 10 SDK compatible with `global.json`
- Current GPU driver with Vulkan support

CMake and Ninja are not part of the initial build path: SharpEmu is a C#/.NET solution. Do not install extra native build tools unless a documented dependency requires them.

## First verification commands

Run from this directory after the SDK is installed:

```powershell
dotnet --list-sdks
dotnet restore SharpEmu.slnx
dotnet build SharpEmu.slnx --configuration Release
dotnet test SharpEmu.slnx --configuration Release
```

Record the actual output. A successful build is not proof that a commercial game boots or renders correctly.

## Scope of the bootstrap

This initial fork setup does not change emulator behavior. First establish a reproducible Windows build and test baseline. Any later code change should be narrow, reviewed against upstream conventions, and accompanied by tests where behavior changes.
