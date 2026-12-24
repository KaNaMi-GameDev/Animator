# Getting started

[Documentation map](index.md) | [Next: Configuration reference](configuration.md)

## Add Animator to a project

Keep the complete folder at `res://modules/Animator/`, including its
`resources/icons` directory. Godot registers the classes from their `class_name`
declarations. Animator does not need an autoload or plugin.

## Build a player in a scene

Add an `AnimatorPlayer` node to the scene. Add a typed `Animator` node as a
direct child of that player. Each child controls one property on its target
node.

For example, to move a `Sprite2D`, add an `AnimatorFloat` child and set:

| Setting | Value |
| --- | --- |
| `node` | The `Sprite2D` node |
| `property` | `position:x` |
| `target_to` | `120` |
| Duration | 0.4 seconds |

Press the player's Play tool button or call `play()` from a script. The player
also exposes Kill, Stop, Resume, and Reset tool buttons. Each animator child
has the same buttons, so the player can be controlled from the animator's
Inspector without selecting the parent node.

A script with a reference to an animator can use its `player` reference to
control the same player. `player_data` gives convenient access to the shared
`AnimatorPlayerData` resource:

```gdscript
@onready var move_animator := $AnimatorPlayer/AnimatorFloat as AnimatorFloat

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		move_animator.player.play()
```

## Create and configure nodes in code

This example creates a player and an animator at runtime:

```gdscript
extends Node2D

@onready var sprite := $Sprite2D as Sprite2D

var player: AnimatorPlayer
var move_animator: AnimatorFloat

func _ready() -> void:
	player = AnimatorPlayer.new()
	add_child(player)

	move_animator = AnimatorFloat.new()
	player.add_child(move_animator)
	move_animator.node = sprite
	move_animator.property = "position:x"
	move_animator.target_to = 120.0
	move_animator.duration = 0.4
	move_animator.target_as_relative = true
	player.finished.connect(_on_player_finished)

	player.play()


func _on_player_finished() -> void:
	print("Movement finished.")
```

Here, the node moves 120 pixels along its x axis from the value at the start of
the tween. Set `target_as_relative` to false for an absolute target.

## Pick a typed animator

Use the animator whose type matches the target property:

| Class | Property type |
| --- | --- |
| `AnimatorBool` | `bool` |
| `AnimatorFloat` | `float` |
| `AnimatorInt` | `int` |
| `AnimatorVector2` | `Vector2` |
| `AnimatorVector3` | `Vector3` |
| `AnimatorVector4` | `Vector4` |
| `AnimatorColor` | `Color` |

Property paths support nested properties. For example, a shader uniform on a
node's material can use `material:shader_parameter/pickup_range` with an
`AnimatorFloat`, or `material:shader_parameter/chroma_key_color` with an
`AnimatorColor`. The material must expose the named shader uniform.
