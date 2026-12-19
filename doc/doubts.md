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
