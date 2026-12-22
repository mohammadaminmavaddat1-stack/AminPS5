<!--
SPDX-FileCopyrightText: 2026 Mohammad Amin Mavaddat
SPDX-License-Identifier: GPL-2.0-or-later
-->

# AminPS5 development roadmap

## Phase 0 - Fork and environment

- [x] Create a GitHub fork of SharpEmu.
- [x] Clone the fork to `D:\AminPS5\source`.
- [x] Configure `origin` (AminPS5) and `upstream` (SharpEmu).
- [x] Create the `aminps5/bootstrap` working branch.
- [ ] Install a .NET 10 SDK compatible with the upstream `global.json`.
- [ ] Restore NuGet dependencies.
- [ ] Build the unmodified upstream solution on this Windows machine.
- [ ] Run the existing automated test suite and record the baseline.

## Phase 1 - Understand before modifying

- Map the CLI, GUI, core CPU, HLE, memory, Vulkan, shader, and audio projects.
- Identify the current application entry point and existing configuration model.
- Review upstream issues and release notes before choosing the first code change.
- Keep upstream behavior and attribution intact.

## Phase 2 - AminPS5 identity and user experience

- Define the product identity and application naming without misrepresenting upstream authorship.
- Evaluate the existing Avalonia GUI before proposing a separate launcher.
- Keep emulator core changes separate from visual branding changes.

## Phase 3 - Compatibility and reliability

- Select one small, reproducible compatibility issue.
- Write or extend a regression test before changing behavior.
- Implement the smallest general fix.
- Verify build, tests, logs, and (where legally available) real runtime behavior.

## Phase 4 - Packaging

- Define release configuration and versioning.
- Package only the emulator and redistributable dependencies permitted by their licenses.
- Do not bundle PlayStation firmware, keys, or commercial game files.
- Publish clear compatibility notes and known limitations.

## Working rules

- Do not claim a game works unless it has actually been tested.
- Do not make broad architecture changes before the baseline is understood.
- Preserve GPL notices and upstream attribution.
- Keep backups and commits before risky changes.
