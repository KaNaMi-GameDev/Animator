# Architecture

[Documentation map](index.md) | [Previous: Scripting reference](scripting.md) |
[Next: Troubleshooting](troubleshooting.md)

## Scene structure

`AnimatorPlayer` owns the tween and manages its direct `Animator` children.
`Animator` is the shared base node; each typed child describes one property
target, one start rule, and one timing step.

`AnimatorPlayerData` holds playback settings. The player creates the resource
when it is missing, then synchronizes each child's `player` and `player_data`
references. These references also let scripts or Inspector buttons control the
player from an animator child.

## Playback flow

When `play()` is called, the player:

1. Ensures the shared data resource exists and handles an already-running tween.
2. Skips disabled children and validates the remaining `Animator` nodes.
3. Applies the player chance check, then each animator's chance check.
4. Samples each selected animator's duration and delay.
5. Creates a Tween and adds target values using each animator's mode.
6. Starts the optional parallel next player after building the sequence.

The children are considered in scene-tree order. `CHAIN` places the next
animator after the previous step; `PARALLEL` adds it to the current step.
`next_mode` controls whether `next_player` starts in parallel or after this
player emits `finished`. Parallel next-player cycles are skipped with a warning.

If an enabled child fails validation, the player stops before creating a
tween. A failed player or animator chance check also skips that call to
`play()`.

## Property validation

The property path is relative to the selected node. Nested subproperties use
colons, such as `position:x` or `material:shader_parameter/fade_amount`.
Periods are accepted as input separators and normalized to colons. Property
names remain case-sensitive.

Before adding tweeners, the player checks that each enabled animator's target
property exists and has the expected Variant type. For example,
`AnimatorVector3` requires a `Vector3` property. A type mismatch prevents the
player from starting. Disabled children do not participate in validation.

## Current and relative values

By default, the tweener reads the current property value when it starts. This
matters for chained steps because each step can start after a prior step has
changed the property.

With `target_as_relative`, the final target is treated as an offset from the
starting value. For example, a `Vector3(0, 0, 2)` target moves two units along z
from the current position. If `target_from_current` is disabled, the explicit
`target_from` value becomes the starting value.

## Initial snapshots and reset

The first successful validation for a node and property path stores that
property's initial value. The Update Initial Value button replaces the stored
value with the current one. `reset()` restores the value captured most
recently by that animator.

## Random values and chance

Random targets, durations, and delays are sampled when the player builds a
sequence. A loop reuses those samples. Calling `play()` again samples new
values. Randomization uses Godot's global random number generator.

Vector and color bounds are component-wise. If a component's minimum and
maximum are both zero, the component keeps its base target value. Any other
pair enables random sampling for that component.

Boolean endpoints use their own random-enable switches. An enabled switch
samples either `true` or `false`; start and end switches operate independently.

Player and animator chance checks are independent. If the player chance fails,
or all enabled animators fail their own chance checks, that call to `play()`
does not start a tween.

## Timing and loops

`speed_scale` is applied to the entire Tween, so it scales both animator
durations and delays. `delay_scale` separately scales the animator delays.
`repeat_count` is the number of full runs; zero means infinite looping.

An infinite sequence needs at least one selected animator with a positive
sampled duration or delay. This avoids an infinite loop with no time to advance.
