# Audacity Studio — Agent Notes

Fork of Audacity 4 (Qt6/QML, MuseScore framework) being transformed into a
Logic Pro–style production DAW. Target platform: Windows first.

## Environment

- Source lives at `C:\Users\Administrator\Documents\Audacity-Studio\audacity-Studio`
- **Junction**: `C:\au4src` -> source dir (short path REQUIRED, see below)
- Build dir: `C:\au4build` (Ninja, Debug)
- Qt: `C:\Qt\6.10.3\msvc2022_64` (installed via `aqtinstall`; Qt 6.11 repo layout
  is incompatible with aqt 3.3.0 — 6.10.x is the newest installable)
- Compiler: MSVC 14.51 (VS 18 Community) + Windows SDK 10.0.26100
- CMake: use `python -m cmake` (pip cmake 4.5.1). CMake <= 3.31 has a broken
  Ninja RC rule AND no VS18 generator. RosBE cmake on PATH is 3.31 — avoid it
  for configuring.

## Build commands

- Configure: `cmd //c C:\au4src\configure_short.bat` (writes to C:\au4build)
- Build: `cmd //c "C:\au4src\build_short.bat"`
- The `.bat` files call vcvars64, set CMAKE_PREFIX_PATH/PATH for Qt.

## Gotchas

- **MAX_PATH**: building inside `Documents\...` fails with C1083 on QML RCC
  objects. Always build via the `C:\au4src` junction + `C:\au4build`.
- Submodules `muse/` and `muse_deps/` are required (already initialized).
- QML is hot-reloadable in dev builds; C++ changes need rebuild.

## Studio theming

- Theme tokens: `src/app/configs/*.cfg` (JSON-ish), loaded as `:/configs/<code>.cfg`
- New theme `studio_dark` registered in `muse/framework/ui/uitypes.h`
  (`allStandardThemeCodes`, `isDarkTheme`), titled in
  `muse/framework/ui/internal/themeconverter.cpp`, listed in
  `src/app/app.qrc`, and exposed via `generalThemes()` in
  `src/appshell/.../themespagemodel.cpp` and
  `src/preferences/.../appearancepreferencesmodel.cpp`.
- Default theme set to `studio_dark` in
  `muse/framework/ui/internal/uiconfiguration.cpp`.
- App name: `version.cmake` -> "Audacity Studio" / `AudacityStudio`,
  GUI id `com.audacitystudio.studio` (compat names kept as Audacity).

## Key UI locations

- App chrome: `src/appshell/qml/Audacity/AppShell/` (platform/win = Windows)
- Edit canvas: `src/projectscene/qml/Audacity/ProjectScene/` (Timeline.qml,
  tracksitemsview/*)
- Design system: `src/uicomponents/qml/Audacity/UiComponents/`
- Project layout: `ProjectPage/ProjectPage.qml` (Muse.Dock panels + toolbars)
