# ADR-0011: Playful design system on Material 3

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

The defining quality of the app is that it feels friendly, colorful and
rewarding, the way Swift Playgrounds does, while being our own visual
identity (no copied assets, characters or layouts). Colors and shapes
must stay consistent across many screens and be accessible.

## Decision

- Build on **Material 3** (`ThemeData` + `ColorScheme.fromSeed`) for
  accessibility, dark mode and adaptive widgets, and layer our own brand
  on top.
- Material comes from the official **`material_ui`** package (publisher
  `flutter.dev`). Since Flutter 3.47, `package:flutter/material.dart` is
  deprecated in favor of it. Always import
  `package:material_ui/material_ui.dart`, never the deprecated library.
- All design tokens live in `lib/ui/core/theme/`:
  - `app_colors.dart`: the brand palette (`AppColors`)
  - `app_dimens.dart`: spacing (`AppSpacing`) and radii (`AppRadii`)
  - `playground_colors.dart`: a `ThemeExtension` for things Material has
    no slot for (lesson accent rotation, later syntax highlighting colors)
  - `app_theme.dart`: assembles light and dark `ThemeData`
- Widgets **never** use raw color literals, magic paddings or ad-hoc
  `TextStyle`s; they read from `Theme.of(context)` or the token classes.
- Visual language: rounded corners (≥ 12 px), gradients for hero areas,
  generous spacing, bold headings, one accent color per chapter, short
  celebratory animations on success.
- Accessibility is required: minimum tap target 48×48, text contrast
  WCAG AA (4.5:1), `Semantics` labels on icon-only buttons, and every
  animation respects `MediaQuery.disableAnimationsOf(context)`.

Details: [docs/guidelines/ui-design.md](../guidelines/ui-design.md).

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Fully custom widget set | Maximum uniqueness | Huge effort, loses Material accessibility |
| Cupertino | Apple look | Odd on Android/Windows/Linux |
| **Material 3 + brand tokens + ThemeExtension** | Accessible defaults, consistent, themeable | Must actively fight the "generic Material" look |

## Consequences

- Restyling the app means editing one folder.
- New visual concepts (e.g. syntax colors) are added as tokens first.
