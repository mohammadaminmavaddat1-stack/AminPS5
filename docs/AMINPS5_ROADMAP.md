<!--
SPDX-FileCopyrightText: 2026 Mohammad Amin Mavaddat
SPDX-License-Identifier: GPL-2.0-or-later
-->

# AminPS5 development roadmap

## Phase 0 - Fork and environment

- [x] Create a GitHub fork of SharpEmu.
- [x] Rename the fork to AminPS5.
- [x] Clone the fork to `D:\AminPS5\source`.
- [x] Configure `origin` (AminPS5) and `upstream` (SharpEmu).
- [x] Create and push the `aminps5/bootstrap` working branch.
- [x] Install a .NET 10 SDK compatible with the upstream `global.json`.
- [x] Restore NuGet dependencies for Windows x64.
- [x] Build the unmodified upstream solution in Release configuration.
- [x] Run the existing automated test suite.

### Baseline results

- Release build: 0 errors, 12 warnings.
- Tests: 14,521 passed, 90 skipped, 0 failed.
- Commercial game execution: not tested.

## Phase 1 - Understand before modifying

- [x] Map the solution projects and their direct project-reference boundaries in `docs/AMINPS5_ARCHITECTURE.md`.
- [x] Identify `SharpEmu.CLI/Program.cs` as the application entry point and confirm that the Avalonia GUI is hosted by the CLI executable.
- [x] Review the latest upstream release and open issue themes before choosing a runtime code change.
- [x] Fetch and compare `upstream/main` with the local branch; local is 6 commits ahead and 0 commits behind the fetched upstream main at `7683654d`.
- [x] Keep upstream behavior and attribution intact during the identity work.

The architecture map is based on the current solution/project files and CLI entry-point source. It is a navigation aid, not a compatibility assessment. The latest upstream release inspected was `v0.0.10-obsidian`; open issue themes include game-specific GPU/Vulkan crashes and compatibility reports. The current local machine uses an NVIDIA RTX 3050 Laptop GPU, so AMD-specific issue reports are not direct reproduction targets.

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

## Phase 2 progress - 2026-12-22

- [x] Change the main GUI window caption to AminPS5.
- [x] Change the visible title-bar brand label to AminPS5.
- [x] Preserve SharpEmu namespaces, assembly identities, resource paths, and upstream attribution.
- [x] Build the full Release solution after the UI changes (0 errors; 10 warnings).
- [x] Launch the Windows GUI and verify that the process remains responsive and the window caption begins with AminPS5.
- [x] Create an AminPS5 application icon and title-bar logo asset.
- [x] Reference the new icon in the Avalonia window and GUI resource project.
- [x] Replace the executable's Windows ApplicationIcon and Win32Icon resources with the AminPS5 icon.
- [x] Rebuild the full Release solution after the executable icon change (0 errors; 12 warnings).
- [x] Extract the built executable's associated Windows icon successfully (32 × 32 system icon handle).

The identity update remains limited to visual branding. No emulator behavior, file-format handling, or compatibility logic was changed. The custom icon assets are `assets/images/AminPS5.ico` and `assets/images/AminPS5.png`; `tools/Generate-AminPS5-Icon.ps1` documents how to regenerate them.
