# Ninja Story - Context

## Glossary

- **Ninja** — The player character. A 2D side-scroller protagonist with tight, snappy movement.
- **Crouch** — The ninja's stealth posture. Activated by holding down arrow. Reduces hitbox height and movement speed. Cannot jump while crouching.
- **Map** — A single continuous side-scrolling level with platforms and ground.

## Design Decisions

- **View**: Side-scroller (side view), like Mario/Mega Man
- **Movement feel**: Tight/snappy — instant direction changes, minimal acceleration
- **Map structure**: Single continuous level (not room-based)
- **Collision**: StaticBody2D shapes for prototype, TileMap planned for later
- **Visual style**: Placeholder colored shapes for now
- **Controls**: Arrow keys (left/right move, down crouch, up jump) + Space (alternate jump)
- **Stealth**: Shadow hide spots — toggle-based, only works when ninja is near a shadow zone
- **Enemies**: Two types — basic guard (patrols back and forth) and sentry (stationary, wider detection range, more health)
- **Detection**: Line-of-sight + range. Crouching reduces detection range.
- **Health**: Ninja has a health bar, enemies deal damage on contact/attack
- **Combat**: Melee attack (close range) + Shuriken (ranged, limited ammo)
- **Death**: Respawn at last visible checkpoint marker
- **Goal**: Reach the end of the level
- **HUD**: Health bar + shuriken count visible on screen
- **Level theme**: Feudal Japan — temples, bamboo, wooden structures, paper lanterns
- **First deliverable**: Full vertical slice — one stealth encounter with movement, one guard type, one shadow hide spot, melee, health, checkpoint, and level end
