@tool
@icon("../resources/icons/animator_vector3.svg")
class_name AnimatorVector3 extends Animator

#region Exports
@export_group("Target", "target_")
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
#endregion
