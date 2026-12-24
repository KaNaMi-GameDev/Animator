@icon("./resources/icons/animator.svg")
@tool
class_name Animator extends Node

#region Enums
enum Type {
	NONE,
	FLOAT,
	INT,
	VECTOR2,
	VECTOR3,
	VECTOR4,
	COLOR,
	BOOL,
	}

enum Mode {
	CHAIN,
	PARALLEL,
	}
#endregion

#region Exports
@export_group("Player", "player_")
@export_tool_button("Play") var player_callback_play: Callable = _player_play
@export_tool_button("Kill") var player_callback_kill: Callable = _player_kill
@export_tool_button("Stop") var player_callback_stop: Callable = _player_stop
@export_tool_button("Resume") var player_callback_resume: Callable = _player_resume
@export_tool_button("Reset") var player_callback_reset: Callable = _player_reset
@export var player_data: AnimatorPlayerData

@export var node: Node
@export_placeholder("Node Property") var property: String
@export var mode: Mode
@export var enabled: bool = true
@export var target_from_current: bool = true
@export var target_as_relative: bool
@export_range(0.0, 100.0, 0.001, "suffix:%") var chance: float = 100.0
@export var transition_type: Tween.TransitionType
@export var ease_type: Tween.EaseType
@export_tool_button("Update Initial Value") var callback_update_node_initial_value: Callable = (
	_update_node_initial_value
	)

@export_group("Duration", "duration_")
@export_range(0.0, 10.0, 0.001, "or_greater", "suffix:s") var duration: float
@export_range(0.0, 10.0, 0.001, "or_greater", "suffix:s") var duration_rand_min: float
@export_range(0.0, 10.0, 0.001, "or_greater", "suffix:s") var duration_rand_max: float

@export_group("Delay", "delay_")
@export_range(0.0, 10.0, 0.001, "or_greater", "suffix:s") var delay: float
@export_range(0.0, 10.0, 0.001, "or_greater", "suffix:s") var delay_rand_min: float
@export_range(0.0, 10.0, 0.001, "or_greater", "suffix:s") var delay_rand_max: float
#endregion

#region Public References
var player: AnimatorPlayer
#endregion

#region Private Variables
var _type: Type
var _node_override: Node

var _initial_node_reference: Node
var _initial_node_property_path: NodePath
var _initial_value: Variant
var _initial_value_is_registered: bool
#endregion

#region Public Methods
func get_type() -> Type:
	return _type


func get_node_property_path() -> NodePath:
	return NodePath(_sanitize_node_property_path()).get_as_property_path()


func get_duration() -> float:
	return maxf(_get_random_float_value(duration, duration_rand_min, duration_rand_max), 0.0)


func get_delay() -> float:
	return maxf(_get_random_float_value(delay, delay_rand_min, delay_rand_max), 0.0)


func get_chance_state() -> bool:
	return randf() < clampf(chance / 100.0, 0.0, 1.0)


func get_node_reference() -> Node:
	return _node_override if is_instance_valid(_node_override) else node


func set_node_override(node_override: Node) -> void:
	_node_override = node_override


func validate() -> bool:
	if _type == Type.NONE:
		_push_error(validate, "Type cannot be None!")
		return false
	
	if not _update_parent_reference():
		return false
	
	var node_property_reference: Variant = _get_node_property()
	
	if node_property_reference == null:
		return false
	
	var node_reference: Node = get_node_reference()
	var node_property_path: NodePath = get_node_property_path()
	
	var expected_type: int = get_target_type()
	var node_property_type: int = typeof(node_property_reference)
	
	if expected_type == TYPE_NIL:
		_push_error(validate, "The Animator does not define a target type!")
		return false
	
	if node_property_type != expected_type:
		_push_error(validate, "Invalid property type: '%s' != '%s'!" % [
			type_string(expected_type), type_string(node_property_type)
			])
		return false
	
	if (
		not _initial_value_is_registered
		or _initial_node_reference != node_reference
		or _initial_node_property_path != node_property_path
		):
			_register_initial_value(node_reference, node_property_path, node_property_reference)
	
	return true


func reset() -> void:
	if not _initial_value_is_registered:
		return
	
	if not is_instance_valid(_initial_node_reference):
		_push_warning(reset, "Cannot reset because the target node was freed!")
		return
	
	_initial_node_reference.set_indexed(_initial_node_property_path, _initial_value)
#endregion

#region Private Methods
func _ready() -> void:
	_update_parent_reference()


func _to_string() -> String:
	return "<Animator%s#%d>" % [_type_to_string(), get_index()]


func _update_parent_reference() -> bool:
	player = null
	player_data = null
	
	var parent_node: Node = get_parent()
	
	if not parent_node is AnimatorPlayer:
		_push_error(_update_parent_reference, "Invalid parent. Expected an AnimatorPlayer!")
		return false
	
	player = parent_node as AnimatorPlayer
	
	if player.data == null:
		_push_warning(_update_parent_reference, "Missing player data! Recreating it...")
		player.data = AnimatorPlayerData.new()
	
	player_data = player.data
	return true


func _get_player_reference() -> AnimatorPlayer:
	return player if _update_parent_reference() else null


func _get_node_property() -> Variant:
	var node_reference: Node = get_node_reference()
	
	if not is_instance_valid(node_reference):
		_push_error(_get_node_property, "Missing node reference!")
		return null
	
	var node_property_path: NodePath = get_node_property_path()
	
	if node_property_path.is_empty():
		_push_error(_get_node_property, "Missing node property reference!")
		return null
	
	var node_property_reference: Variant = node_reference.get_indexed(node_property_path)
	
	if node_property_reference == null:
		_push_error(_get_node_property, "Property '%s' was not found on node: %s!" % [
			node_property_path, node_reference
			])
		return null
	
	return node_property_reference


func _register_initial_value(
	node_reference: Node,
	node_property_path: NodePath,
	value: Variant,
	) -> void:
		_initial_node_reference = node_reference
		_initial_node_property_path = node_property_path
		_initial_value = value
		_initial_value_is_registered = true


func _sanitize_node_property_path() -> String:
	return property.strip_edges().replace(".", ":")


func _update_node_initial_value() -> void:
	if not validate():
		return
	
	var node_property_reference: Variant = _get_node_property()
	
	if node_property_reference == null:
		return
	
	_register_initial_value(get_node_reference(), get_node_property_path(), node_property_reference)


func _get_random_float_value(value: float, rand_min: float, rand_max: float) -> float:
	if rand_min == 0.0 and rand_max == 0.0:
		return value

	return randf_range(minf(rand_min, rand_max), maxf(rand_min, rand_max))


func _push_error(source: Callable, message: String) -> void:
	push_error(_generate_push_message(source, message))


func _push_warning(source: Callable, message: String) -> void:
	push_warning(_generate_push_message(source, message))


func _generate_push_message(source: Callable, message: String) -> String:
	var source_id: int = -1
	var source_method: String = "N/A"

	if not source.is_null() and source.is_valid():
		source_id = source.get_object_id()
		source_method = source.get_method()

	return "Animator%s#%d.%s :: %s" % [_type_to_string(), source_id, source_method, message]


func _type_to_string() -> String:
	match _type:
		Type.FLOAT: return "Float"
		Type.INT: return "Int"
		Type.VECTOR2: return "Vector2"
		Type.VECTOR3: return "Vector3"
		Type.VECTOR4: return "Vector4"
		Type.COLOR: return "Color"
		Type.BOOL: return "Bool"
		_: return "None"


func _player_play() -> void:
	var player_reference: AnimatorPlayer = _get_player_reference()
	
	if player_reference != null:
		player_reference.play()


func _player_kill() -> void:
	var player_reference: AnimatorPlayer = _get_player_reference()
	
	if player_reference != null:
		player_reference.kill()


func _player_stop() -> void:
	var player_reference: AnimatorPlayer = _get_player_reference()
	
	if player_reference != null:
		player_reference.stop()


func _player_resume() -> void:
	var player_reference: AnimatorPlayer = _get_player_reference()
	
	if player_reference != null:
		player_reference.resume()


func _player_reset() -> void:
	var player_reference: AnimatorPlayer = _get_player_reference()
	
	if player_reference != null:
		player_reference.reset()
#endregion

#region Abstract Methods
func get_target_type() -> int:
	return TYPE_NIL


func get_target_to() -> Variant:
	return null


func get_target_from() -> Variant:
	return null
#endregion
