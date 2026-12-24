# Configuration reference

[Documentation map](index.md) | [Previous: Getting started](getting-started.md) |
[Next: Scripting reference](scripting.md)

## AnimatorPlayer

`AnimatorPlayer` manages its direct `Animator` children.

| Setting | Behavior |
| --- | --- |
| `data` | Shared `AnimatorPlayerData` configuration. The player creates one if missing. |
| `node_override` | Optional node used by every child instead of its `node` reference. |
| `next_player` | Player to start as the next pass. |
| `next_mode` | Starts the next player in parallel or after this player finishes. |

The player has Play, Kill, Stop, Resume, and Reset tool buttons. Each child
`Animator` has matching buttons that control its parent player. The child also
exposes `player` and `player_data` references for scripts.

## AnimatorPlayerData

| Setting | Default | Behavior |
| --- | --- | --- |
| `restart_if_running` | `false` | Restart if `play()` is called while a tween is running. |
| `repeat_count` | `1` | Number of full sequence runs. `0` repeats indefinitely. |
| `speed_scale` | `1.0` | Scales all tween durations and delays. Values above `1` run faster. |
| `delay_scale` | `1.0` | Scales each animator's configured delay. |
| `chance` | `100` | Percentage chance that the player starts on a call to `play()`. |

An infinite repeat count needs at least one selected animator with a positive
sampled duration or delay. This avoids an infinite zero-time loop.

## Animator

Every typed animator inherits these settings from `Animator` and must be a
direct child of an `AnimatorPlayer`.

| Setting | Default | Behavior |
| --- | --- | --- |
| `player_data` | Player's data | Convenience reference to the shared `AnimatorPlayerData`. |
| `node` | — | Node whose property is animated. |
| `property` | — | Property path on that node, such as `position:x`. |
| `mode` | `CHAIN` | Chain after the previous step or run alongside it. |
| `enabled` | `true` | Disabled children are ignored during validation and playback. |
| `target_from_current` | `true` | Starts from the property value when this tweener begins. |
| `target_as_relative` | `false` | Treats the final target as an offset from the starting value. |
| `chance` | `100` | Percentage chance this animator is included on a player run. |
| `transition_type` | `LINEAR` | Tween transition curve. |
| `ease_type` | `EASE_IN` | Where the transition curve is applied. |
| `duration` | `0` | Base tween duration in seconds. |
| `duration_rand_min`, `duration_rand_max` | `0`, `0` | Random bounds. Both zero use `duration`. |
| `delay` | `0` | Base delay in seconds. |
| `delay_rand_min`, `delay_rand_max` | `0`, `0` | Random bounds. Both zero use `delay`. |

The Update Initial Value tool button captures the current property value for
`reset()`. A successful validation also captures a value the first time that
node and property path are used.

## Typed target settings

Each typed animator provides `target_to` and `target_from` values with matching
random bounds. Random endpoints, durations, and delays are sampled when the
player builds a sequence. Repeats reuse those samples; calling `play()` again
chooses new values.

For vector and color targets, a component whose minimum and maximum are both
zero keeps the matching component from the base target. Other components are
sampled independently. Reversed minimum and maximum values are normalized.

The available target types are `bool`, `float`, `int`, `Vector2`, `Vector3`,
`Vector4`, and `Color`. `AnimatorBool` has `target_to_rand_enabled` and
`target_from_rand_enabled` switches. Each enabled switch chooses `true` or
`false` randomly when its endpoint is sampled. Leave `target_as_relative`
disabled for boolean targets.

`AnimatorFloat` also provides degree-oriented target fields. With the
`radians_as_degrees` Inspector hint, displayed values are degrees while the
stored GDScript values remain radians.

## Property paths

Use colon-separated paths for nested properties. Periods are also accepted and
converted to colons, so `position.x` becomes `position:x`. Property names remain
case-sensitive.

The path is relative to the selected node. For shader parameters, include the
material property path, for example:

```text
material:shader_parameter/fade_amount
```

Choose the animator type according to the uniform's actual value type.
