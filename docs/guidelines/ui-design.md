# UI design

Based on [ADR-0011](../adr/0011-playful-design-system.md).

## Feel

Friendly, bright, rewarding. The learner should feel that experimenting is
safe and fun. We take inspiration from the *spirit* of Swift Playgrounds,
but use **our own** visual identity: no copied artwork, characters,
icons or layouts.

## Tokens (lib/ui/core/theme/)

| Token | Use |
| ----- | --- |
| `AppColors.grape` | Brand seed, primary actions |
| `AppColors.ocean` | Navigation, information |
| `AppColors.mint` | Success, "your code ran!" |
| `AppColors.sunshine` | Highlights, rewards, stars |
| `AppColors.tangerine` | Hints |
| `AppColors.berry` | Errors, but shown kindly ("Almost! Let's look at line 3") |
| `AppSpacing.*` | All paddings and gaps (4, 8, 16, 24, 40) |
| `AppRadii.*` | Corner radii (12 small, 24 large) |
| `PlaygroundColors` | Chapter accent rotation (`accentAt(index)`) and future syntax colors |

Adding a color means adding a token first, never a literal in a widget.

## Rules

- Rounded everything: cards `AppRadii.large`, buttons `StadiumBorder`.
- Each chapter has one accent color; lessons in it use that accent.
- Hero areas use gradients of 2 to 3 brand colors; content areas stay calm
  (plain surface) so code stays readable.
- Code is shown in a monospace font with syntax colors from
  `PlaygroundColors`, on a surface with sufficient contrast in both themes.
- Errors are messages from a friend: plain language, what happened, what
  to try. Never just a stack trace.
- Celebrate success: a short animation (≤ 600 ms) and a kind message.
- Support light and dark theme from the first screen.

## Accessibility (must)

- Tap targets ≥ 48×48 logical pixels.
- Text contrast ≥ 4.5:1 (3:1 for large text).
- Icon-only buttons have a `tooltip` or `Semantics(label: ...)`.
- Respect `MediaQuery.disableAnimationsOf(context)` and text scaling up to
  200% without overflow.
- Never use color as the only way to convey information (add icons/text).
