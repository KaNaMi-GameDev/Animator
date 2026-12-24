@tool
@icon("../resources/icons/animator_vector4.svg")
class_name AnimatorVector4 extends Animator

#region Exports
@export_group("Target", "target_")
@export_subgroup("To", "target_to_")
@export var target_to: Vector4
@export var target_to_rand_min: Vector4
@export var target_to_rand_max: Vector4

@export_subgroup("From", "target_from_")
@export var target_from: Vector4
@export var target_from_rand_min: Vector4
@export var target_from_rand_max: Vector4
#endregion

#region Public Methods
func get_target_type() -> int:
	return TYPE_VECTOR4


func get_target_to() -> Vector4:
	return _get_random_vector4_value(target_to, target_to_rand_min, target_to_rand_max)


func get_target_from() -> Vector4:
	return _get_random_vector4_value(target_from, target_from_rand_min, target_from_rand_max)
#endregion

#region Private Methods
func _ready() -> void:
	_type = Animator.Type.VECTOR4
	super._ready()


func _get_random_vector4_value(value: Vector4, rand_min: Vector4, rand_max: Vector4) -> Vector4:
	return Vector4(
		_get_random_float_value(value.x, rand_min.x, rand_max.x),
		_get_random_float_value(value.y, rand_min.y, rand_max.y),
		_get_random_float_value(value.z, rand_min.z, rand_max.z),
		_get_random_float_value(value.w, rand_min.w, rand_max.w)
		)
#endregion
