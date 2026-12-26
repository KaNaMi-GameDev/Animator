@icon("./resources/icons/animator_color.svg")
@tool
class_name AnimatorColor extends Animator

#region Exports
@export_group("Target", "target_")
@export_tool_button("Reverse") var callback_reverse: Callable = _reverse_targets

@export_subgroup("To", "target_to_")
@export var target_to: Color = Color.WHITE
@export var target_to_rand_min: Color = Color.TRANSPARENT
@export var target_to_rand_max: Color = Color.TRANSPARENT

@export_subgroup("From", "target_from_")
@export var target_from: Color = Color.WHITE
@export var target_from_rand_min: Color = Color.TRANSPARENT
@export var target_from_rand_max: Color = Color.TRANSPARENT
#endregion

#region Public Methods
func get_target_type() -> int:
	return TYPE_COLOR


func get_target_to() -> Color:
	return _get_random_color_value(target_to, target_to_rand_min, target_to_rand_max)


func get_target_from() -> Color:
	return _get_random_color_value(target_from, target_from_rand_min, target_from_rand_max)
#endregion

#region Private Methods
func _ready() -> void:
	_type = Animator.Type.COLOR
	super._ready()


func _get_random_color_value(value: Color, rand_min: Color, rand_max: Color) -> Color:
	if rand_min == Color.TRANSPARENT and rand_max == Color.TRANSPARENT:
		return value
	
	return Color(
		_get_random_float_value(value.r, rand_min.r, rand_max.r),
		_get_random_float_value(value.g, rand_min.g, rand_max.g),
		_get_random_float_value(value.b, rand_min.b, rand_max.b),
		_get_random_float_value(value.a, rand_min.a, rand_max.a)
		)


func _reverse_targets() -> void:
	var target_to_prev: Color = target_to
	var target_to_rand_min_prev: Color = target_to_rand_min
	var target_to_rand_max_prev: Color = target_to_rand_max
	
	var target_from_prev: Color = target_from
	var target_from_rand_min_prev: Color = target_from_rand_min
	var target_from_rand_max_prev: Color = target_from_rand_max
	
	target_to = target_from_prev
	target_to_rand_min = target_from_rand_min_prev
	target_to_rand_max = target_from_rand_max_prev
	
	target_from = target_to_prev
	target_from_rand_min = target_to_rand_min_prev
	target_from_rand_max = target_to_rand_max_prev
#endregion
