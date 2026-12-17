# State variables

The flags and timestamps of the original that guard a phase or compute
a time, in the parts that the port covers, with what became of each one.
"Gone" means the port has no variable for it.

| Original | Where | What it guards | In the port |
|----------|-------|----------------|-------------|
| `colliding_with_mouse` | `engine/game/gameobject.lua:60-66` | the change of the mouse over an object, to call `on_mouse_enter` and `on_mouse_exit` | gone: two awaits in a loop (`src/button.atm`) |
| `Button.selected` | `buy_screen.lua:653` | the look of a button, and whether a click counts | gone: the phase *over* draws the light look and accepts clicks |
| `Button.text` (set on enter and exit) | `buy_screen.lua:654, 662` | the color of the text, by phase | gone: two texts, each drawn by its phase |
| `MainMenu.transitioning` | `mainmenu.lua:90, 180` | the menu stops updating while the next screen starts | gone: the menu is aborted when the transition covers it |
| `TransitionEffect.dead` | `shared.lua:469, 471` | the end of the effect, for its group to remove it | gone: the end of the task |
| `TransitionEffect.text` (set to `nil`) | `shared.lua:469, 471` | whether the text is drawn | gone: the drawing ends with the task |
| `Player.dead` | `player.lua:1618, 1623` | a dead unit stops: every method checks it | gone: the task of the unit ends |
| `Player.leader` | `player.lua:1757` | which movement a unit runs, set on the follower that becomes the leader | gone: a follower phase that ends on `:Snake.lead`, then the leader phase (`src/snake.atm:177-206`) |
| `Player.following` | `player.lua:1420` | the effects of a follower that reaches its place, once | gone: a first step before the loop of the follower |
| `Player.followers`, `Player.parent` | `player.lua:1754-1788` | the links of the snake, moved on every death | one vector of records, `A.units`, in order |
| `Seeker.dead` | `enemies.lua:535` | as `Player.dead` | gone: the task of the seeker ends |
| `Seeker.being_pushed` | `enemies.lua:297, 709` | the tumble after a push, until it slows below 25 | gone: a phase of the loop of the seeker (`src/seeker.atm:83-112`) |
| `Physics.steering_enabled` | `enemies.lua:298, 710` | no steering while pushed | gone: the phase of the push does not steer |
| `seeking`, `wandering`, `separating` (and six others) | `engine/game/steering.lua` | which forces of the tick count | gone: the forces add up in one vector, consumed by `steer_update` |
| `Flashes.f` (with a tagged timer) | `engine/game/flashes.lua` | a white flash after a hit | gone: a flash is a task in the pool `fs` of its object, and the object is white while the pool is not empty (`vfx.flashing`; the author's decision, 2026-12-17: a flash now ends with its object, not with the task that started it) |
| `HPBar.hidden` (with a tagged timer) | `objects.lua:198-203` | the bar of hp, shown for 2 s after a hit | gone: the bar shows while the pool `shows` of the unit has a `ShowHp` |
| `Arena.spawning_enemies` (with tagged timers) | `arena.lua:230-231, 298, 320, 1034-1078` | the next wave and the end wait while enemies spawn | gone: the pool `spawns` of tasks that spawn |
| `Arena.quitting` | `arena.lua:425` | the end of a level happens once | gone: the end is after the loop of waves, in a `par :any` with death |
| `Arena.died` | `arena.lua:820` | no spawns and no end after death | gone: death aborts the waves (`par :any`) |
| `Arena.arena_clear_text` (as a flag) | `arena.lua:672` | the clear happens once | gone: as `quitting` |
| `Arena.start_time` | `arena.lua:206-210` | the countdown, and the HUD reads it | the number shown, a field for the HUD; the countdown is a loop of three, and the HUD's phases follow `:Hud.countdown` and `:Hud.go` |
| `Arena.wave` | `arena.lua:205, 217` | the number of the wave, read by the condition of the end and by the HUD | the number shown; the waves are `loop w in A.max_waves` |
| `Seeker.headbutt_charging` | `enemies.lua:186-191` | no second headbutt while one charges; the seeker aims | gone: the loop of the attack; the seeker aims while its pool `e.aims` holds a task (the author's decision, 2026-12-17) |
| `Seeker.headbutting` | `enemies.lua:193, 198, 410-432` | the dash: no chasing, and a hit ends it | gone: a task `Dash` in the pool `e.dashes`; the chase and the contact with a unit test the pool, and the contact emits `:Headbutted`, which ends the dash (the author's decision, 2026-12-17) |
| `Seeker.last_headbutt_time` | `enemies.lua:182, 184, 194` | 10 s between headbutts | gone: `await WaitReal(10)` beside the dash |
| `Seeker.shooting` | `enemies.lua:222, 308` | the shooter aims instead of chasing | gone: a `Hold` in the pool `e.aims` from the first shot on (the author's decision, 2026-12-17) |
| `Seeker.speed_boosting` (a timestamp, with a tagged timer) | `enemies.lua:269-277, 719-720` | the factor of a speed boost, and its end | gone as a timestamp: a task (`SpeedBoosts`) with the time in a local; the factor `e.boost` remains |
| `ShopCard.selected` | `buy_screen.lua:1617, 1638, 1651, 1659-1662` | the look of a card, its pulse, and whether a click buys it | gone: the phase *over* of the card; its background is a drawing muted out of it (`:Card.out`) |
| `ShopCard.owned`, `ShopCard.owned_n` (set by `refresh`) | `buy_screen.lua:1597-1611` | the marks of the copies in the party, refreshed by every writer | gone: computed when the card draws (`owned_marks`) |
| `CharacterPart.just_created` | `buy_screen.lua:1162-1163, 1211` | no sale in the first 0.1 s of a square | gone: the sale by a right click is a task of the square that starts after 0.1 s |
| `selected` of the buttons of the shop (reroll, lock, level, GO) | `buy_screen.lua:706, 717, 733, 741, 769, 789, 797, 822-872, 996-1040` | the look, and whether a click counts | gone: the phases of `ShopButton` |
| `GoButton.transitioning` | `buy_screen.lua:690, 709` | GO starts the level once | gone: after GO, the shop awaits forever, until the transition aborts it |
| `locked_state` (a global) | `buy_screen.lua:61, 136, 173, 703, 763-765, 1625` | the cards kept for the next shop, rewritten by four writers | the fields `run.locked` and `run.cards`, written by the shop only |
| `Seeker.jester_cursed`, `bane_cursed`, `infested`, `silenced` (tagged timers) | `enemies.lua:730-760` | the curses, read when the enemy dies or attacks | one table of the curses on the enemy, `e.curses` (the author's decision, 2026-12-17), each entry kept by its `Cursed`, read on death or on an attack; a new curse ends the old one by `:Cursed` (no token) |
| `Seeker.barbarian_stunned` | `player.lua:2486-2489`, `enemies.lua:477` | twice the damage and no attacks | kept as a field (`stunned`) set by a task for its time |
| `Seeker.slowed` (a tagged timer) | `enemies.lua:724-727` | the speed | kept, set by one task that restarts on a new slow (`SeekerSlows`) |
| `Seeker.taunted` (a tagged timer) | `player.lua:2842`, `enemies.lua:306` | the target of the chase | gone: the pool `taunts` of the seeker, with at most one `Taunted` whose field `body` is the body of the construct; it ends after 4 s, on a new taunt, or on `:Construct.gone` (the author's decision, 2026-12-17) |
| `Seeker.push_invulnerable` | `enemies.lua:296, 445, 707` | a hit only flashes while pushed by some elites | gone: the loop of hits has two phases, switched by `:Invulnerable` from the push phase (the author's decision, 2026-12-17) |
| `Seeker.juggernaut_push`, `launcher_push` | `enemies.lua:299, 375-382` | the damage on a wall while thrown | gone: the damage rides the `:Push` (`thrown`), and the wall branch of the push phase hits (the author's decision, 2026-12-17) |
| `Seeker.pyrod` | `enemies.lua:441-442, 593-599` | an area on death after the hit of a pyromancer | gone: the hit carries it (`[pyrod=a]`), and the death reads the last hit |
| `Seeker.doom`, `usurer_count` | `enemies.lua:758, 771` | counts toward a big hit | gone: loops of awaits on `:Curse` (`loop in 2 {...}`, `loop in passives.lv(...)`) |
| `Player.chain_infused` (a tagged timer) | `player.lua:1727-1730` | the sparks of a hit | kept as a token field |
| `Player.divined`, `Player.undead` | `player.lua:813-818, 1600-1611` | a second life, ten more seconds | `divined` gone: a task `Divined` in the pool `divines` of the unit, sent by the priest, which saves the unit on `:Unit.lethal` (the author's decision, 2026-12-17); `undead` gone: a phase of 10 s after the loop of the life, and the drawing turns to an outline on `:Unit.undead` |
| `Player.fairyd` | `player.lua:693-727, 1454` | the halo of the fairy | gone: the halo reads the speed it gives |
| `Player.hasted` (a timestamp, with a tagged timer) | `player.lua:3853, 1329-1332` | the speed of haste, by the time since the orb | gone as a flag: a task `Hasted` in the pool `u.hastes`, at most one, whose field `t0` is the time from which the unit computes its speed (2026-12-17, the session's recommendation, followed by the author's rule) |
| `sorcerer_count`, `dg_counter`, `barrager_counter` | `player.lua:58-73, 376, 644` | the repeats of the sorcerers, the gun kata, the volley | `sorcerer_count` gone (a task `Sorcery` per unit, a loop of awaits on `:Sorcery.cast`; the author's decision, 2026-12-17); `dg_counter` gone (`Shoot` emits `:Shot`, counted by `GunKatas`); `barrager_counter` gone (`loop i in 3`) |
| `Player.stored_heal` | `player.lua:1568-1570` | the healing of the psykeeper | kept as a field |
| `Critter.invulnerable` | `player.lua:3887-3888, 3933` | no hit in the first 0.5s | gone: `await 500ms` before its loop of hits |
| `HealingOrb.cant_be_picked_up`, `Gold.cant_be_picked_up` | `player.lua:3670-3671, 3777-3778` | no pickup in the first 0.5s | gone: `await 500ms` before awaiting a unit |
| `Arena.choosing_passives` | `arena.lua:719, 294, 361, 1127` | the arena waits for the choice | gone: the choice is a step of `Clear` |
| `PassiveCard.selected`, `ItemCard.selected` | `buy_screen.lua:1392, 1443, 1542` | the look, and whether a click counts | gone: the phases of the card, and the background of the item muted out of its phase *over* |
| `info_text` of an object under the mouse (`Button`, `LevelButton`, `CharacterPart`, `CharacterIcon`, `ClassIcon`, `ItemCard`, `PassiveCard`) | `buy_screen.lua:119-128, 1261-1323, 1395-1416, 1515-1562, 1759-1788, 2013-2060` | whether a text is open, to close it on exit, on death, and before making it again | gone: the text is a branch of the phase *over* of its owner (`src/info.atm`) |
| `info_text`, `info_text_2` of a message (`BuyScreen`, `GoButton`, `RerollButton`, `LevelButton`, `ItemCard`), with a tagged timer | `buy_screen.lua:275-322, 692-700, 824-864, 998-1027, 1445-1452` | one message at a time for its owner, closed 2 s after the last request | gone: a task per owner (`Messages`), whose 2 s start again in a `par :any` |
| `CharacterPart.highlighted` | `buy_screen.lua:1335-1345, 2004-2050` | the look of a square while the icon of one of its classes is under the mouse | gone as a flag: the colors of the square are data, set on `:Shop.highlight` |
| `CharacterPart.grabbed`, `BuyScreen.unit_grabbed` | `buy_screen.lua:1170-1201`, `BuyScreen:draw` | a unit dragged in the party: its squares are not drawn in their row, and the screen draws a ghost of them at the mouse | gone: the dragged square emits `:Shop.grab` and `:Shop.drop`, and each square of the row draws its row phase and its ghost phase in turn; `unit_grabbed` gone: the drag is a phase of the square, from the click to the release |
| `BuyScreen.in_tutorial` | `buy_screen.lua:84, 185-209, 222-233` | the shop stops (its groups are not updated) and Escape closes the tutorial instead of opening the options | gone: the shop is toggled off but for `:draw` while the tutorial runs beside it (`toggle on :Shop.on`) |
| `Arena.in_credits` | `arena.lua:361, 395-404, 811, 896-907`, `SteamFollowButton` | the buttons of the win stop, the screen darkens, Escape closes the credits | gone: the buttons are toggled off while the credits run (`WinButtons`) |

In the port, 57 of the 71 are gone. Of the other 14, five are data now:
the factors `slowed` and `boost`, the cards of the shop (`run.cards`),
and the numbers that the HUD shows (`start_time`, `wave`). The other 9
are in the list below.

## What remains

The inventory of 2026-12-16 (every `var`, field and C static of `src`,
`eng` and the C of `eng/*.h` that an `if` or a `match` reads to decide
what to do next). Each line says what would remove it, and why it is
not removed yet.

| What | Where | What would remove it | Why it stays |
|------|-------|----------------------|--------------|
| `e.stunned` | `src/seeker.atm` (`TimedField`), read by the attacks of the elites, by the hit and by the death | a pool of the stuns of the seeker (`#stuns > 0`) | kept by the author's decision (2026-12-17): as the original, the end of an older stun clears the flag while a newer one runs (two barbarians, or a stunning strike), and the enemy is free but still slowed until the newer one ends; a pool would keep it stunned to the end of the longer |
| `e.curses.silenced` | `src/seeker.atm` (`Cursed`), read by the attacks of the elites and by the death | events `:Silence.on`/`off` and attack loops that pause on them | an entry of the table of curses that the author chose (#50); read at any moment by three other tasks; pausing the attacks (`mute`) would also stop their clocks, which the original does not |
| `u.stored_heal` | `src/snake.atm` | | an amount of damage with a threshold, not a count of events: data |
| `run.locked` | `src/shop.atm`, saved in the run | | it outlives the shop and is saved |
| `timer` of `Cooldown`, `tk.t` of `Every` | `src/attack.atm` | `await` of the period | the period changes in every tick (`aspd_m`), the timer is drawn, and `Every` carries the remainder |
| `pp.chain_infused` | `src/snake.atm`, read by `ProjectileHit` | stamped on the projectile at the shot | projectiles in flight would change |
| `A.spawns_prevented` | `src/spawn.atm`, `src/level.atm` | | a quantity, produced by spawns and consumed every 8 s: data |
| `HELD.*.n`, `HELD.*.since` | `src/input.atm` | events of turning | polled in every step by the leader, the camera and the ouroboros |
| `CAM.shakes[].t0` | `src/fx.atm` | a task per shake | the elapsed time is the datum of the amplitude, and the camera sums the shakes in a fixed order |
| `timer` of `anim.During` | `eng/anim.atm` | | the elapsed time of an interpolation: data; it ends in the first tick past the duration (`doc/relaxed.md`) |
| `EG_SND`, `PW_OK` | `eng/eng.h`, `eng/phys.h` | | guards at the C boundary, set once |
| `EG_PREMUL_OK`, `EG_CUR`, `EG_GEN`/`EG_DONE`, `PW_USED`/`PW_DEAD_N` | `eng/eng.h`, `eng/phys.h` | | a probe of the driver, the current canvas, the channels of the mixer thread, the slots of the bodies: state of the C libraries |

Reviewed on 2026-12-17, under the author's rule (follow the session's
recommendation, stop only when unsure): each line above stays, for the
reason in it. `e.stunned` and `e.curses.silenced` are decisions of the
author (#48, #50); the timers of `Cooldown`, `Every` and `During`, the
`t0` of the shakes, `stored_heal`, `spawns_prevented` and `run.locked`
are data (an elapsed time, an amount, a saved choice);
`pp.chain_infused` is a property of a projectile, stamped at the shot;
`HELD` mirrors the keyboard, which the original polls in every frame
(`input:down`); the C statics are the state of the C libraries.

Gone in the port since the first count (port-only flags and counters):
the blink `shown` of ten effects (`mute <:draw> on :Blink`), `homing_on`,
`enabled` of the steering, `last` of a seeker (the value of its life),
`spawn_effect`, the free reroll (a price), `flash` of a class icon (a
color), the flags of searches (early returns, `iter.any`/`all`), `alive`
of the constructs (`:Construct.gone`), `shielded`, `boss_level` (the mode
of the arena), the tokens of `Cursed` and `launcher_curse` (`:Cursed`),
the elapsed times of the speed boost, the boss attack and the force of
an area (`anim.During`), and `EG_OFF` in C (an argument).
