@tool
@icon("../resources/icons/animator_int.svg")
class_name AnimatorInt extends Animator

#region Exports
@export_group("Target", "target_")
@export_subgroup("To", "target_to_")
@export var target_to: int
@export var target_to_rand_min: int
@export var target_to_rand_max: int

@export_subgroup("From", "target_from_")
@export var target_from: int
@export var target_from_rand_min: int
@export var target_from_rand_max: int
#endregion

#region Public Methods
func get_target_type() -> int:
	return TYPE_INT


func get_target_to() -> int:
	return _get_random_int_value(target_to, target_to_rand_min, target_to_rand_max)


func get_target_from() -> int:
	return _get_random_int_value(target_from, target_from_rand_min, target_from_rand_max)
#endregion

#region Private Methods
func _ready() -> void:
	_type = Animator.Type.INT
	super._ready()


func _get_random_int_value(value: int, rand_min: int, rand_max: int) -> int:
	if rand_min == 0 and rand_max == 0:
		return value
	
	return randi_range(mini(rand_min, rand_max), maxi(rand_min, rand_max))
#endregion
