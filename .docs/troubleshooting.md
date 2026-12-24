# Troubleshooting

[Documentation map](index.md) | [Previous: Architecture](architecture.md)

## The player does not start

- Confirm each typed `Animator` is a direct child of an `AnimatorPlayer`.
- Confirm at least one animator is enabled and passes its chance check.
- Check the Godot output for missing nodes, empty paths, or type mismatches.
- Confirm the target node and property are available when `play()` is called.
- Confirm an infinite sequence has a positive sampled duration or delay.

If the player chance fails, or every animator chance fails, the player does not
create a Tween or emit `finished`.

## A property type is rejected

Use the animator whose target type matches the property's Variant type. For
example, use `AnimatorBool` for a boolean property, `AnimatorFloat` for
`rotation:x`, and `AnimatorVector3` for `position`. A whole `Vector3` property
and one of its float components need different animator classes.

## A nested property path is not found

Use a property path relative to the target node. Nested property names use
colons. For example, `material:shader_parameter/fade_amount` targets a shader
uniform on the node's material. The material and uniform must exist.

Property names are case-sensitive. Periods can be used in place of colons for
nested properties, but are converted before lookup.

## The result resets to an unexpected value

The reset value is captured on the first successful validation for the current
node and property path. Change the node or path and the next valid `play()`
captures a new baseline. Use Update Initial Value to explicitly replace the
current baseline before calling `reset()`.

## The player runs at the wrong speed

Increase `speed_scale` to make the sequence faster and decrease it to make it
slower. `delay_scale` changes only animator delays. Random durations and delays
are sampled once per call to `play()` and reused for each loop.

## Parallel animators fight over a property

Give parallel animators distinct target properties. If multiple tweeners write
the same property at once, their updates can compete. Chain same-property
changes when they need to run in order.

## Stop, resume, and reset behave differently

`stop()` stops the Tween and resets its timeline. It does not restore animated
properties. `resume()` continues the stopped Tween. `kill()` removes the active
Tween without restoring values. `reset()` kills the Tween and restores the
captured initial values.
