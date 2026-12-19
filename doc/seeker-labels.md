# The seeker: stun and silence as labels

PORTS.md, section 0 (lang 6842f5be). Two states of a seeker were fields:
`e.stunned` (set by `TimedField`) and `e.curses.silenced` (set by
`Cursed`). Other tasks read them with `if`: the attacks of the elites,
the hit (double damage when stunned) and the death (no last act). They
become labels of the seeker task, read as `e.task ?? ::stunned::` and
`e.task ?? ::silenced::` (`pub ?? ...` inside the seeker).

## Stun

As the original (`enemies.lua`, `stun`: `self.stunned = true;
self.t:after(d, function() self.stunned = false end)`, an untagged timer
per stun), the end of any stun ends the state, also while a newer stun
runs (the author's decision, 2026-12-17, TODO #48). Each stun is a timer
task in the pool `stuns`; the state ends when any of them ends.

| From | Event | To |
|------|-------|----|
| `::free::` | `:Stun` (a timer of `d` joins `stuns`) | `::stunned::` |
| `::stunned::` | `:Stun` (one more timer) | `::stunned::` |
| `::stunned::` | any timer of `stuns` ends | `::free::` |

```
pin stuns = tasks()
spawn {
    loop s on :Stun { spawn @stuns Stun(s.d) }
}
spawn {
    loop {
        ::free::    await :Stun
        ::stunned:: await :any stuns
    }
}
```

## Silence

As `Cursed` (`'silenced'`, a tagged timer): a new silence restarts the
duration. Sent by the silencer (`:Curse`, `c.duration`) and by the
silencing strike (4s), both as `:Silence [to, d]`.

| From | Event | To |
|------|-------|----|
| `::spoken::` | `:Silence [d]` | `::silenced::` (for `d`) |
| `::silenced::` | `:Silence [d]` | `::silenced::` (for the new `d`) |
| `::silenced::` | `d` elapses | `::spoken::` |

```
spawn {
    loop {
        ::spoken::
        val s = await :Silence
        do {
            ::silenced::
            var d = s.d
            loop {
                val n = par :any { await(d) ; nil } with { await :Silence }
                until !n
                set d = n.d
            }
        }
    }
}
```
