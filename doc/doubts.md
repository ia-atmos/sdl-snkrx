# Doubts

The doubts of the general review of 2026-12-19 (migration, PORTS.md
section 0, IDIOMS.md), decided on the conservative side, without the
author, who reviews them at the end. Each: what, the options, the
choice, why.

## 1. `u.chain_infused` (the infusion of the stormweaver)

What: a field set for 4s by `Cursed` in the unit, read at the hit of a
projectile through its parent (`pp.chain_infused`). It would be a label
of the unit (`::infused::`), read as `pp.task ?? ::infused::`.

Options: A, the label; B, keep the field.

Choice: B.

Why: a projectile may hit after its unit died. The field then stays as
it was (the `Cursed` is aborted with the unit, as the timer of a dead
object of the original never fires), and the hit still sparks; a label
of a dead task cannot be read (`invalid ?? : unexpected dead task`), so
the label would change the game in that case. The parent may also be a
construct, which has no such label.

## 2. The contact of a unit with a seeker that died in the same step

What: `o.attack ?? ::dashing::` (doc/elite-labels.md) on an enemy whose
task ended in this step, which still collides: `invalid ?? : unexpected
dead task`.

Options: A, test `o.attack ?? ::dead::` first; B, take the enemy out of
the contacts when it dies.

Choice: A.

Why: the same as the pool before it (an empty pool of a dead seeker
gave no dash); B changes the order of the contacts.

## 3. Liveness read as membership (`is.in(x, A.enemies)`, `A.units`)

What: the critters, the automaton and the summons choose a new target
when theirs is no longer in `A.enemies`, in each step; the psyker orbs
(`attack.atm`, `until !is.in(p.parent, A.units)`), the areas that follow
a unit and the bodyguards end when their unit leaves `A.units`. PORTS.md
section 0, rule 4, says lifetime is scope: the orb could live in a pool
of its unit, the target be watched (`watching target.task`).

Options: A, scope and watching; B, keep the reads.

Choice: B.

Why: the lists are the data of the world, as the original (`table.any`,
`main.current.main:get_objects_by_classes`); an object that ends with its
unit ends in the same reaction, not at the next step, and a target
watched ends the chase at its death, not when the list changes: both
change the order of the steps, so the suite would change.

## 4. The bar of a unit under the arena (`CharacterHP`)

What: `u.hp <= 0` read in each `:draw` to draw a dead unit grey.

Options: A, two phases, alive and dead, on the end of the unit; B, keep.

Choice: B.

Why: the bar draws the hp, which is data; at 0 hp it is grey. The unit
dies at 0 hp in the same reaction, so the phases would say the same.

## 5. SHOULD idioms left as they are (IDIOMS.md, 2026-12-19)

What: `library-clamp-random`, the 11 inline `math.max(lo, math.min(hi,
v))`; `draw-spawn-first` in `Star` (`src/shared.atm`); `spawner-draws-
random`.

Options: A, rewrite; B, keep.

Choice: B (the helper `clamp` of `eng/color.atm` did go to `math.clamp`,
whose bounds are constants there).

Why: `math.clamp` raises when the low bound is above the high one, where
the inline form gives the low bound: at `src/shop.atm` the bounds come
from the size of a row, which may be 0. Moving the drawing of `Star` to a
`spawn` first, or a random draw to the spawner, may change the order of
the draws and of the random numbers, so the suite.
