# Changelog

## Unreleased

* **Breaking:** all 6 styles (Outline, Linear, Bold, Broken, BoldDuotone,
  LineDuotone) are now `vector_graphics` assets — the 4 previously
  font-backed styles no longer expose `IconData`. Use the new `AuraIcon`
  widget everywhere instead of `Icon(...)`.
* **Breaking:** `DuotoneIcon` renamed to `AuraIcon`; `AuraDuotoneIconData`
  renamed to `AuraIconData`. Neither is duotone-specific anymore.
* Dropped the Node.js (`fantasticon`) and Inkscape dependencies from the
  codegen pipeline entirely — `vector_graphics` renders strokes natively at
  runtime, so the stroke-to-fill conversion that existed only to produce
  font glyphs is no longer needed. The pipeline is now pure Dart.

## [2.0.0](https://github.com/Aura-Corporate/aura-icons/compare/v1.1.0...v2.0.0) (2026-12-30)


### ⚠ BREAKING CHANGES

* upstream solar-icons bump ([#9](https://github.com/Aura-Corporate/aura-icons/issues/9)) renames and removes icons (e.g. *-cross -> *-x, *-add -> *-plus, *-remove -> *-x/*-minus).

### Features

* bump upstream solar-icons to 87014b8a ([c6243e9](https://github.com/Aura-Corporate/aura-icons/commit/c6243e98efe030cb7309bccbce08b6d6c8749e1b))

## [1.1.0](https://github.com/Aura-Corporate/aura-icons/compare/v1.0.1...v1.1.0) (2026-08-03)


### Features

* Add search, color switching, and new icons to example app ([#6](https://github.com/Aura-Corporate/aura-icons/issues/6)) ([2589335](https://github.com/Aura-Corporate/aura-icons/commit/2589335f6bba20d429b79d3430b86d94598a435d))
* Handle accent color for DuoTone styles ([#8](https://github.com/Aura-Corporate/aura-icons/issues/8)) ([fa3bd17](https://github.com/Aura-Corporate/aura-icons/commit/fa3bd175366335481063ca56f5d880132eb80c19))

## [1.0.1](https://github.com/Aura-Corporate/aura-icons/compare/v1.0.0...v1.0.1) (2026-07-29)


### Bug Fixes

* Exclude tool/ from published package and rename to aura_solar_icons ([#2](https://github.com/Aura-Corporate/aura-icons/issues/2)) ([a911f5c](https://github.com/Aura-Corporate/aura-icons/commit/a911f5c3ad47caaea1d2461070ba63eda074e3b6))

## 1.0.0 (2026-07-29)


### Features

* aura_solar_icons vector icon package ([4403fe4](https://github.com/Aura-Corporate/aura-icons/commit/4403fe4449851c125815aab2364ee8cf037dc7db))


### Bug Fixes

* drop text labels from the icon gallery golden ([37cfeac](https://github.com/Aura-Corporate/aura-icons/commit/37cfeacf538e4c13a7194a33228cf6b8aceb9e40))
* pass --repo to gh pr edit in release workflow ([234061e](https://github.com/Aura-Corporate/aura-icons/commit/234061e826ca0d99a898ff17cfd6a5c161a6d505))

## 0.1.0

* Initial scaffold: codegen pipeline pulling icon artwork from
  `saoudi-h/solar-icons`, generating IconData-based fonts for Outline, Linear,
  Bold, Broken, and vector_graphics-based `DuotoneIcon` support for
  BoldDuotone and LineDuotone.
