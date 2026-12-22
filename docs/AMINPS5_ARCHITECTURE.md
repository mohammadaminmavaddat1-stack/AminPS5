<!--
SPDX-FileCopyrightText: 2026 Mohammad Amin Mavaddat
SPDX-License-Identifier: GPL-2.0-or-later
-->

# AminPS5 architecture map

This document records the current upstream SharpEmu project boundaries as inspected in the solution and project files. It is a navigation aid, not a claim that the emulator is feature-complete.

## Application entry and user interface

- `SharpEmu.CLI` builds the Windows `SharpEmu.exe` application host. Its `Program.Main` configures startup, routes no-argument launches to the GUI, parses game-launch arguments, and creates the runtime.
- `SharpEmu.GUI` is an Avalonia class library hosted by the CLI executable. It owns the desktop launcher and session/configuration UI; it is not a separate emulator executable.
- The GUI project references Core, GnmMode, Libs, Logging, and LibAtrac9. The CLI references Core, GnmMode, Debugger, GUI, and Logging.

## Runtime and platform layers

- `SharpEmu.Core` is the central runtime/CPU project. Its project references HLE, Libs, and Logging, and it uses Iced for x86 instruction support.
- `SharpEmu.HLE` contains host-side emulation support and generated NID-name resources. Its project references Logging and the SourceGenerators build component.
- `SharpEmu.GnmMode` depends on Core and provides the alternate GNM runtime path used by the CLI.
- `SharpEmu.Libs` contains shared platform and device-facing support, including the Vulkan video presenter code referenced by existing compiler warnings.
- `SharpEmu.ShaderCompiler` is the backend-neutral shader compiler layer.
- `SharpEmu.ShaderCompiler.Vulkan` consumes the shader compiler project and emits SPIR-V; its project comments explicitly keep Vulkan API bindings outside this code-generation backend.
- `SharpEmu.Debugger` and `SharpEmu.DebugClient` provide the live-debugger host/client projects.
- `SharpEmu.Logging`, `SharpEmu.SourceGenerators`, and `SharpEmu.LibAtrac9` are supporting projects.

## Existing automated test projects

- `SharpEmu.SourceGenerators.Tests`
- `SharpEmu.ShaderCompiler.Tests`
- `SharpEmu.Libs.Tests`

The current solution does not expose separate Core, HLE, GUI, or CLI test projects. A future behavior fix should first identify the nearest existing test seam; add a focused test in the owning project when practical rather than changing unrelated layers.

## Safe change boundaries

1. Keep presentation/branding changes inside GUI and application-resource configuration.
2. Keep command-line parsing and process startup changes inside CLI, with focused tests or reproducible command checks.
3. Treat Core, HLE, GNM, memory management, and Vulkan presenter changes as runtime-sensitive. Establish a failing regression test before changing behavior.
4. Preserve upstream project boundaries and GPL notices. Do not bundle firmware, keys, or proprietary game data.
