# The elites: aim and dash as labels

PORTS.md, section 0 (lang 6842f5be). The chase of a seeker aimed while
the pool `e.aims` held a task and stopped steering while the pool
`e.dashes` held one; the contact with a unit read `#o.dashes` to choose
the damage. The pools stood for phases of the attack of the elite. They
become labels of `EliteAttack`, whose task the seeker keeps (`atk`, and
`e.attack` for the units): `atk ?? ::aiming::`, `?? ::charging::`,
`?? ::dashing::`.

## Shooter (`enemies.lua:215-235`)

| From | Event | To |
|------|-------|----|
| start | 2 to 4 s | `::aiming::`, for good (it shoots every 4 to 6 s) |

## Headbutter (`enemies.lua:180-200, 410-432`)

| From | Event | To |
|------|-------|----|
| `::approaching::` | the leader within 76, not silenced or stunned | `::charging::` |
| `::charging::` | 2 s (white) | `::dashing::` |
| `::dashing::` | 0.75 s, an enemy met, or `:Headbutted` (a unit met) | `::recovering::` |
| `::recovering::` | 10 s of real time since the dash started | `::approaching::` |

```
task EliteAttack (A, e, fx, shots) {
    match e.elite {
        :shooter => {
            await(2s to 4s)
            ::aiming::
            loop { ... }
        }
        :headbutter => {
            ...
            loop {
                ::approaching:: loop on :step { until near ... }
                ::charging::    await anim.Tween(2, ...)
                ...
                par :all {
                    await anim.WaitReal(10)
                } with {
                    ...
                    ::dashing::    await Dash(e, fx)
                    ::recovering::
                }
            }
        }
        ...
    }
}
;; the seeker: pin atk = spawn elite.EliteAttack(...); set :out e.attack = atk
;; the chase:  (atk ?? ::aiming::) || (atk ?? ::charging::) => aims
;;             atk ?? ::dashing:: => no steering
;; the unit:   o.attack ?? ::dashing:: => the big hit, and :Headbutted
```
