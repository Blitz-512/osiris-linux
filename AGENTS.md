# AGENTS.md - OSIRIS Repository Guidance

## Project identity

- OSIRIS is a BlueBuild Fedora Atomic OS image based on Fedora Silverblue.
- Use **OSIRIS** in user-facing names, descriptions, labels, and documentation.
- Use lowercase technical slugs and image IDs, for example `osiris-linux`, `osiris`, and registry/image tags.
- Do not turn technical identifiers into display names or add capitalization inconsistently.

## Desktop direction

- The desktop is GNOME on Fedora Atomic.
- Present a macOS-style layout: a GNOME top bar/menu-bar treatment and a persistent dock-style application launcher, with macOS-like window-control and workflow conventions where supported.
- Keep GNOME rather than replacing or wrapping it with a separate desktop environment.
- Prefer GNOME-native configuration and established extensions/modules when implementing layout changes.
- Treat desktop layout choices as image defaults; preserve Fedora Atomic/BlueBuild upgrade safety.

## Repository layout

- BlueBuild module configuration belongs in `recipes/recipe.yml`.
- System payloads belong under `files/`, organized to mirror the target filesystem (for example, `files/system/usr/share/...`).
- Custom scripts belong under `files/scripts/` unless image content clearly belongs under `files/system/`.
- Keep BlueBuild modules cleanly organized: put module declarations and their ordering in `recipes/recipe.yml`, and supporting files/scripts in `files/`.
- Avoid duplicating configuration or creating parallel module trees. Do not add ad hoc module implementations outside this repository's established recipe/files structure.
- Existing directories such as `modules/` should not be used as a dumping ground for new module configuration or payloads.

## Assets

- PlusJakartaSans fonts are installed from `files/system/usr/share/fonts/`.
- The icon theme is `kora`, located at `files/system/usr/share/icons/kora`.
- The cursor theme is `OSIRIS-Cursors`, located at `files/system/usr/share/icons/OSIRIS-Cursors`.
- OSIRIS logo mappings:
  - `Deck.png` is the App drawer / launcher icon and is referenced by desktop/extension configuration as `/usr/share/pixmaps/Deck.png`.
  - `topbar-darkmode.png` is the top bar logo for `color-scheme='prefer-dark'`.
  - `topbar-lightmode.png` is the top bar logo for light mode.
- Do **not** rename files or directories inside `kora`, `OSIRIS-Cursors`, or `fonts`.
- Preserve upstream asset filenames and internal references; configuration changes may reference these assets by their existing names, but must not require renaming or restructuring them.
- If asset cache or metadata updates are required, use the theme's existing tooling/patterns and avoid rewriting or deleting the supplied theme set.

## Configuration conventions

- Prefer declarative BlueBuild modules and static system payloads over imperative runtime setup.
- For GNOME defaults, use the repository's dconf/system configuration structure under `files/system/etc/dconf/` unless a BlueBuild module or established project pattern requires another location.
- Keep YAML readable and ordered: recipe metadata, base image/version, then modules in execution order.
- Quote or escape values when required by YAML, shell, or BlueBuild syntax.
- Keep changes narrowly scoped to OSIRIS behavior; do not normalize unrelated files or reformat large vendored asset trees.

## Changes and validation

- Make the smallest coherent change that satisfies the request.
- Check `recipes/recipe.yml` and `files/` for existing patterns before adding equivalent configuration.
- Do not assume an image build is available locally. At minimum, inspect/validate YAML and changed paths; run a BlueBuild/container build when the required tooling and environment are available.
- When changing recipe modules or asset paths, verify that source paths exist and destination paths are correct.
- Preserve signed-image and signing-policy behavior unless the task explicitly changes it.
- If build tooling is unavailable or a build fails, report the exact command and error rather than claiming success.
