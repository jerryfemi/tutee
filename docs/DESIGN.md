# Design

The working rules for building UI. The full guide is `tutee-design-guide-v2.md` in the Tutee project on claude.ai. Exact values are in `lib/app/theme/tokens.dart`.

**Feeling:** playful, bright and soft, like chatting with a funny friend at a café. The look is the same on every platform.

## Rules
- **Round everything.** No sharp corners.
- **Pressable things sit on a solid darker edge** and squish down when pressed. Use `SquishyPressable`, `SquishyButton` or `SquishyIconButton`. Never a blurry shadow.
- **One strong colour block per screen.** Sky-white background, white cards.
- **Sentence case.** No all-caps.
- **Fredoka** for headings, buttons and French lines. **Nunito** for reading. Nothing under 12px, and reading text at least 14px.
- **French first,** with the English smaller and muted underneath.
- **Mobile first,** designed at 390 x 844. Touch targets are at least 44 x 44.

## Colour
| Colour | Means |
|---|---|
| Cobalt | Main action, the learner |
| Coral | Try again, end call |
| Mint | Correct |

- Coral buttons carry dark text. White on coral fails contrast.
- Never show right or wrong by colour alone. Add an icon.
- No yellow, except in confetti. Pompon's purple is never a UI colour.

## Icons
Solar, through `AppIcons`. Solid for controls. Two-tone only at 40px and larger. No emoji.

## Pompon
- His orb shows his state (idle, listening, thinking, speaking). No status text pills.
- Do not recolour him or put him on a busy background.

## Motion
Motion explains what happened. With "reduce motion" on, use a fade or no movement.

## Avoid
Red Xs, gradients, glass effects, grey boxes in a grid, stock Material widgets showing through.
