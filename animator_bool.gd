@icon("./resources/icons/animator_bool.svg")
@tool
class_name AnimatorBool extends Animator

#region Exports
@export_group("Target", "target_")
@export_tool_button("Reverse") var callback_reverse: Callable = _reverse_targets

@export_subgroup("To", "target_to_")
@export var target_to: bool
@export var target_to_rand_enabled: bool

@export_subgroup("From", "target_from_")
@export var target_from: bool
@export var target_from_rand_enabled: bool
#endregion

#region Public Methods
func get_target_type() -> int:
	return TYPE_BOOL


func get_target_to() -> bool:
	return _get_random_bool_value() if target_to_rand_enabled else target_to


func get_target_from() -> bool:
	return _get_random_bool_value() if target_from_rand_enabled else target_from
#endregion

#region Private Methods
func _ready() -> void:
	_type = Animator.Type.BOOL
	super._ready()


func _get_random_bool_value() -> bool:
	return randi() & 0x01


func _reverse_targets() -> void:
	var target_to_prev: bool = target_to
	var target_from_prev: bool = target_from
	
	target_to = target_from_prev
	target_from = target_to_prev
#endregion
