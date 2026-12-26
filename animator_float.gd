@icon("./resources/icons/animator_float.svg")
@tool
class_name AnimatorFloat extends Animator

#region Exports
@export_group("Target", "target_")
@export_tool_button("Reverse") var callback_reverse: Callable = _reverse_targets

@export_subgroup("To", "target_to_")
@export var target_to: float
@export var target_to_rand_min: float
@export var target_to_rand_max: float

@export_subgroup("To/Degrees", "target_to_degrees_")
@export var target_to_degrees_enabled: bool
@export_range(-180.0, 180.0, 1.0, "radians_as_degrees") var target_to_degrees: float
@export_range(-180.0, 180.0, 1.0, "radians_as_degrees") var target_to_degrees_rand_min: float
@export_range(-180.0, 180.0, 1.0, "radians_as_degrees") var target_to_degrees_rand_max: float

@export_subgroup("From", "target_from_")
@export var target_from: float
@export var target_from_rand_min: float
@export var target_from_rand_max: float

@export_subgroup("From/Degrees", "target_from_degrees_")
@export var target_from_degrees_enabled: bool
@export_range(-180.0, 180.0, 1.0, "radians_as_degrees") var target_from_degrees: float
@export_range(-180.0, 180.0, 1.0, "radians_as_degrees") var target_from_degrees_rand_min: float
@export_range(-180.0, 180.0, 1.0, "radians_as_degrees") var target_from_degrees_rand_max: float
#endregion

#region Public Methods
func get_target_type() -> int:
	return TYPE_FLOAT


func get_target_to() -> float:
	if target_to_degrees_enabled:
		return _get_random_float_value(
			target_to_degrees, target_to_degrees_rand_min, target_to_degrees_rand_max
			)
	
	return _get_random_float_value(target_to, target_to_rand_min, target_to_rand_max)


func get_target_from() -> float:
	if target_from_degrees_enabled:
		return _get_random_float_value(
			target_from_degrees, target_from_degrees_rand_min, target_from_degrees_rand_max
			)
	
	return _get_random_float_value(target_from, target_from_rand_min, target_from_rand_max)
#endregion

#region Private Methods
func _ready() -> void:
	_type = Animator.Type.FLOAT
	super._ready()


func _reverse_targets() -> void:
	var target_to_prev: float = target_to
	var target_to_rand_min_prev: float = target_to_rand_min
	var target_to_rand_max_prev: float = target_to_rand_max
	var target_to_degrees_enabled_prev: bool = target_to_degrees_enabled
	var target_to_degrees_prev: float = target_to_degrees
	var target_to_degrees_rand_min_prev: float = target_to_degrees_rand_min
	var target_to_degrees_rand_max_prev: float = target_to_degrees_rand_max
	
	var target_from_prev: float = target_from
	var target_from_rand_min_prev: float = target_from_rand_min
	var target_from_rand_max_prev: float = target_from_rand_max
	var target_from_degrees_enabled_prev: bool = target_from_degrees_enabled
	var target_from_degrees_prev: float = target_from_degrees
	var target_from_degrees_rand_min_prev: float = target_from_degrees_rand_min
	var target_from_degrees_rand_max_prev: float = target_from_degrees_rand_max
	
	target_to = target_from_prev
	target_to_rand_min = target_from_rand_min_prev
	target_to_rand_max = target_from_rand_max_prev
	target_to_degrees_enabled = target_from_degrees_enabled_prev
	target_to_degrees = target_from_degrees_prev
	target_to_degrees_rand_min = target_from_degrees_rand_min_prev
	target_to_degrees_rand_max = target_from_degrees_rand_max_prev
	
	target_from = target_to_prev
	target_from_rand_min = target_to_rand_min_prev
	target_from_rand_max = target_to_rand_max_prev
	target_from_degrees_enabled = target_to_degrees_enabled_prev
	target_from_degrees = target_to_degrees_prev
	target_from_degrees_rand_min = target_to_degrees_rand_min_prev
	target_from_degrees_rand_max = target_to_degrees_rand_max_prev
#endregion
