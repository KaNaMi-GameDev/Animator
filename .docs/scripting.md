# Scripting reference

[Documentation map](index.md) | [Previous: Configuration reference](configuration.md) |
[Next: Architecture](architecture.md)

## Animator

`Animator` is the base `Node` class for every typed animator. It defines the
shared enums, exports, player references, validation, and common playback data.

| Enum or method | Description |
| --- | --- |
| `Animator.Type` | `NONE`, `FLOAT`, `INT`, `VECTOR2`, `VECTOR3`, `VECTOR4`, `COLOR`, `BOOL`. |
| `Animator.Mode` | `CHAIN` or `PARALLEL`. |
| `type_to_string(type)` | Static helper that returns a readable type label. |
| `get_type()` | Returns this animator's `Animator.Type`. |
| `get_target_type()` | Returns the Godot Variant type expected by this animator. |
| `get_target_to()` | Returns the final target value, including any random sampling. |
| `get_target_from()` | Returns the explicit start value, including any random sampling. |
| `get_node_property_path()` | Returns the normalized property path. |
| `get_node_reference()` | Returns the valid override when present, otherwise `node`. |
| `get_duration()` | Returns the configured or randomized duration. |
| `get_delay()` | Returns the configured or randomized delay. |
| `get_chance_state()` | Samples whether the animator passes its chance check. |
| `validate()` | Checks the parent player, node, property path, and property type. |
| `reset()` | Restores the captured initial value when available. |
| `set_node_override(node)` | Sets the target override used by the player. |

Each animator exposes `player` and `player_data` references. Child Inspector
buttons call the parent player's `play()`, `kill()`, `stop()`, `resume()`, and
`reset()` methods.

## Typed animator classes

Each typed animator inherits the shared options from `Animator` and provides
`get_target_type()`, `get_target_to()`, and `get_target_from()`.

| Class | Target members |
| --- | --- |
| `AnimatorBool` | Boolean targets and independently randomized start/end switches. |
| `AnimatorFloat` | Float targets and bounds, with optional degree fields. |
| `AnimatorInt` | Integer targets and bounds. |
| `AnimatorVector2` | `Vector2` targets and component bounds. |
| `AnimatorVector3` | `Vector3` targets and component bounds. |
| `AnimatorVector4` | `Vector4` targets and component bounds. |
| `AnimatorColor` | Color targets and RGBA bounds. |

`AnimatorBool` samples an enabled random endpoint as either `true` or `false`.
Its random switches are separate for the start and end values. The shared
start switch is used only when `target_from_current` is disabled.

Target values and the actual property must have the same Variant type. For
example, `AnimatorFloat` can target `rotation:x`, while a whole `position`
property needs the matching vector animator.

## AnimatorPlayer

| Signal or method | Description |
| --- | --- |
| `finished` | Emitted when a finite sequence completes. |
| `loop_finished(loop_index)` | Emitted after completed loops before the final run. |
| `play()` | Validates enabled children and starts a tween sequence. |
| `kill()` | Kills the active tween. |
| `stop()` | Stops the active tween and resets its time position. |
| `resume()` | Resumes the stopped tween. |
| `reset()` | Kills the tween and restores captured initial values. |

An enabled animator that fails validation prevents the player from starting. If
all enabled animators validate but none pass their chance checks, the player
does not start a tween or emit completion signals.

## AnimatorPlayerData

`AnimatorPlayerData` is a `Resource` shared by the player and its animator
children. Its exported fields are `restart_if_running`, `repeat_count`,
`speed_scale`, `delay_scale`, and `chance`.
