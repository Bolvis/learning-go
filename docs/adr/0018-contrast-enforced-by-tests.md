# ADR-0018: Color contrast is enforced by tests

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Dawid Stasiak

## Context

ADR-0011 required WCAG AA contrast, but nothing checked it, and the first
version shipped white text on bright colors (white on mint was 2.2:1, on
ocean 3.9:1, on grape 4.4:1; AA needs 4.5:1). Button and chip text was
hard to read. A playful palette and readable text can coexist, but only
if every color comes with a known text color.

## Decision

- Every color used as a background for text is defined as a **`ColorPair`**
  (`background` + `foreground`) in `AppColors` / `PlaygroundColors`.
  Widgets take both colors from the same pair; they never combine a brand
  color with an arbitrary text color.
- Bright colors (sunshine, tangerine, mint…) carry dark text (`ink`);
  white text only sits on **deep** variants (`grapeDeep`, `oceanDeep`,
  `mintDeep`, …), which are also used for gradients behind text.
- The Material `ColorScheme` is generated with `contrastLevel: 0.5`
  (medium contrast) and button labels are bold.
- A unit test (`test/ui/core/theme/contrast_test.dart`) checks **every
  pair, every gradient stop and the main `ColorScheme` pairs of both
  themes** for a ratio of at least **4.5:1**. Adding a color without
  passing this test fails CI.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Manual review | No code | Already failed once |
| Darken the whole palette | Simple | Loses the bright, playful look |
| **Pairs + automated contrast test** | Bright colors stay, readability guaranteed | Slightly more verbose tokens |

## Consequences

- Designers and agents add colors as pairs; the test tells them
  immediately whether a pair is readable.
