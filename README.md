# Godot Games

Two 3D/2D game projects built in Godot 4 while learning engine architecture,
gameplay systems, and scene composition.

| Project | Type | Engine | Highlights |
|---|---|---|---|
| [`souls-like-3d`](./souls-like-3d) | 3D action / souls-like | Godot 4 | Third-person combat, Jolt physics, animation state handling |
| [`zombie-survival`](./zombie-survival) | 2D top-down survival | Godot 4 | Wave spawning, weapon/inventory system, audio & settings menus |

---

## souls-like-3d

A third-person 3D action prototype exploring melee combat and character control.

**Built with:** Godot 4 · GDScript · [Godot Jolt](https://github.com/godot-jolt/godot-jolt) physics extension
**Art:** [KayKit Adventurers](https://kaylousberg.itch.io/) (free asset pack, see `Assets/.../License.txt`)

<!-- TODO: describe 2-3 systems you actually implemented, e.g.
     - state machine driving player attack / dodge / hit-stun
     - camera lock-on targeting
     - hitbox / hurtbox collision layers -->

### Running it
Requires the Godot Jolt extension. Only the Windows and Linux binaries are
committed — for macOS, iOS or Android, download the matching build from the
[Godot Jolt releases](https://github.com/godot-jolt/godot-jolt/releases) into
`addons/godot-jolt/`.

---

## zombie-survival

A 2D top-down survival shooter with waves, pickups, and a full menu flow.

**Built with:** Godot 4 · GDScript

<!-- TODO: describe 2-3 systems you actually implemented, e.g.
     - enemy wave spawner with difficulty scaling
     - weapon switching + ammo/coin economy
     - virtual joystick for touch input (see /joystick) -->

---

## Notes

Editor caches (`.godot/`) are excluded — open each project once in Godot 4 and
it will regenerate its import cache.

Third-party assets and addons remain under their original licenses.
