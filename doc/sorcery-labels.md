# The sorcerers: the repeat as a label

PORTS.md, section 0 (lang 6842f5be). An attack asked the counter of its
unit whether it was repeated with an event that the counter answered in
the event itself (`:Sorcery.cast [due]`): a request and a reply. The
counter becomes a task with a label, `::due::`, which the attack reads
before it counts itself (`u.sorcery ?? ::due::`, then `:Sorcery.cast`).

With sorcerers of level 1, 2, 3, of every k = 4, 3, 2 attacks of a unit
the last is repeated (`player.lua:58-73`, `sorcerer_count`).

| From | Event | To |
|------|-------|----|
| `::counting::` | the (k-1)-th `:Sorcery.cast` | `::due::` |
| `::due::` | `:Sorcery.cast` (this attack is repeated) | `::counting::` |

```
task Sorcery (A) {
    if l > 0 {
        loop {
            ::counting::
            loop in k - 1 { await :Sorcery.cast }
            ::due::
            await :Sorcery.cast
        }
    }
}
;; the attack: val due = u.sorcery ?? ::due:: ; act.send(u, :Sorcery.cast) ; due
