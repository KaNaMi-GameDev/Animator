@icon("./resources/icons/animator_vector3.svg")
@tool
class_name AnimatorVector3 extends Animator

#region Exports
@export_group("Target", "target_")
@export_tool_button("Reverse") var callback_reverse: Callable = _reverse_targets

@export_subgroup("To", "target_to_")
@export var target_to: Vector3
@export var target_to_rand_min: Vector3
@export var target_to_rand_max: Vector3

@export_subgroup("From", "target_from_")
@export var target_from: Vector3
@export var target_from_rand_min: Vector3
@export var target_from_rand_max: Vector3
#endregion

#region Public Methods
func get_target_type() -> int:
	return TYPE_VECTOR3


func get_target_to() -> Vector3:
	return _get_random_vector3_value(target_to, target_to_rand_min, target_to_rand_max)


func get_target_from() -> Vector3:
	return _get_random_vector3_value(target_from, target_from_rand_min, target_from_rand_max)
#endregion

#region Private Methods
func _ready() -> void:
	_type = Animator.Type.VECTOR3
	super._ready()


func _get_random_vector3_value(value: Vector3, rand_min: Vector3, rand_max: Vector3) -> Vector3:
	return Vector3(
		_get_random_float_value(value.x, rand_min.x, rand_max.x),
		_get_random_float_value(value.y, rand_min.y, rand_max.y),
		_get_random_float_value(value.z, rand_min.z, rand_max.z)
		)


func _reverse_targets() -> void:
	var target_to_prev: Vector3 = target_to
	var target_to_rand_min_prev: Vector3 = target_to_rand_min
	var target_to_rand_max_prev: Vector3 = target_to_rand_max
	
	var target_from_prev: Vector3 = target_from
	var target_from_rand_min_prev: Vector3 = target_from_rand_min
	var target_from_rand_max_prev: Vector3 = target_from_rand_max
	
	target_to = target_from_prev
	target_to_rand_min = target_from_rand_min_prev
	target_to_rand_max = target_from_rand_max_prev
	
	target_from = target_to_prev
	target_from_rand_min = target_to_rand_min_prev
	target_from_rand_max = target_to_rand_max_prev
#endregion
