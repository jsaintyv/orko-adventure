# Spells

## Rule: one casted artifact at a time

The player can only have **one casted crate** active at any moment. When the
player casts a new crate (key **T**), any previously casted crate is despawned.

### How it works

- All casted crates (and future magic artifacts) are stored as children of a
  dedicated node named **`casted`** in the current level.
- Before spawning a new crate, the game counts the instances under `casted`.
  If any exist, each one is despawned.
- Despawning plays the crate's **`casting`** animation (once, no loop) and
  frees the crate when the animation finishes — while the new crate appears
  at the same time.
- The new crate's normal sprite is hidden at spawn and revealed when its
  `casting` animation reaches the **2nd frame**.

### Implementation notes

- `scripts/player.gd` — `spawn_crate()`, `despawn_crate()`, `get_casted_node()`.
- `scenes/crate.tscn` — contains the `Casting` AnimatedSprite2D (hidden by
  default) with the `casting` animation.
