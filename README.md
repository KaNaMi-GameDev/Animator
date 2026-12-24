# Animator

> **Important:** This documentation was created using AI. The module's code
> itself was not created by AI.

Animator is a small, scene-based animation module for Godot 4.8 or higher. It
builds Tween sequences from typed `Animator` child nodes, making it useful when
targets depend on current values or need to be chosen at runtime. `Animator` is
the base node; `AnimatorBool`, `AnimatorFloat`, `AnimatorInt`, `AnimatorVector2`,
`AnimatorVector3`, `AnimatorVector4`, and `AnimatorColor` define typed targets.

## Start here

Keep the complete folder at `res://modules/Animator/`. Add an `AnimatorPlayer`
node, then add one or more typed `Animator` nodes as its children. Set each
animator's target node and property path, configure its target value and timing,
then call `play()` on the player.

```gdscript
extends Node2D

func _ready() -> void:
	var player: AnimatorPlayer = AnimatorPlayer.new()
	add_child(player)

	var move_animator: AnimatorFloat = AnimatorFloat.new()
	player.add_child(move_animator)
	move_animator.node = $Sprite2D
	move_animator.property = "position:x"
	move_animator.target_to = 120.0
	move_animator.duration = 0.4

	player.play()
```

Animator supports `bool`, `float`, `int`, `Vector2`, `Vector3`, `Vector4`, and
`Color` properties. It also supports randomized targets, duration, delay,
per-animator chance, relative targets, chained or parallel animators, and
next-player passes. For shader uniforms, target the material's
`shader_parameter/name` property with the matching typed animator.
Use Animator when targets depend on runtime values or randomness; use
AnimationPlayer when you need authored tracks.

## Guides

| Guide | Contents |
| --- | --- |
| [Documentation map](.docs/index.md) | Guide list and suggested reading order |
| [Getting started](.docs/getting-started.md) | Scene setup and a complete example |
| [Configuration reference](.docs/configuration.md) | Player data and animator settings |
| [Scripting reference](.docs/scripting.md) | Classes, signals, and public methods |
| [Architecture](.docs/architecture.md) | Validation, target capture, sequencing, and randomness |
| [Troubleshooting](.docs/troubleshooting.md) | Common setup and playback problems |
