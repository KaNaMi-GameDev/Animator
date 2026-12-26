@icon("./resources/icons/animator_player.svg")
@tool
class_name AnimatorPlayer extends Node

#region Signals
signal requested
signal finished
signal loop_finished(loop_index: int)
#endregion

#region Exports
@export_tool_button("Play") var tool_callback_play: Callable = play
@export_tool_button("Kill") var tool_callback_kill: Callable = kill
@export_tool_button("Stop") var tool_callback_stop: Callable = stop
@export_tool_button("Resume") var tool_callback_resume: Callable = resume
@export_tool_button("Reset") var tool_callback_reset: Callable = reset
@export var data: AnimatorPlayerData: set = _set_data
@export var node_override: Node

@export_group("Next Pass", "next_")
@export var next_player: AnimatorPlayer
@export var next_mode: Animator.Mode
#endregion

#region Private Variables
var _tween: Tween
#endregion

#region Public Methods
func play() -> void:
	_set_data(data)
	
	if _tween != null:
		if _tween.is_valid() and _tween.is_running() and not data.restart_if_running:
			return
		
		if _tween.is_valid():
			_tween.kill()
		
		_tween = null
	
	var animators: Array[Animator] = _get_animators()
	var enabled_animators: Array[Animator]
	
	for animator: Animator in animators:
		if not animator.enabled:
			continue
		
		animator.set_node_override(node_override)
		
		if not animator.validate():
			return
		
		enabled_animators.append(animator)
	
	if enabled_animators.is_empty():
		return
	
	if randf() >= clampf(data.chance / 100.0, 0.0, 1.0):
		return
	
	var selected_animators: Array[Animator]
	
	for animator: Animator in enabled_animators:
		if animator.get_chance_state():
			selected_animators.append(animator)
	
	if selected_animators.is_empty():
		return
	
	var selected_durations: Array[float]
	var selected_delays: Array[float]
	
	for animator: Animator in selected_animators:
		selected_durations.append(animator.get_duration())
		selected_delays.append(animator.get_delay() * maxf(data.delay_scale, 0.0))
	
	if data.repeat_count == 0 and not _has_non_zero_timing(selected_durations, selected_delays):
		push_error("Infinite looping requires a positive duration or delay!")
		return
	
	requested.emit()
	
	_tween = create_tween()
	_tween.set_loops(data.repeat_count)
	_tween.set_speed_scale(maxf(data.speed_scale, 0.001))
	_tween.finished.connect(_on_tween_finished)
	_tween.loop_finished.connect(_on_tween_loop_finished)
	
	for animator_index: int in selected_animators.size():
		var animator: Animator = selected_animators[animator_index]
		var node_reference: Node = animator.get_node_reference()
		var node_property_path: NodePath = animator.get_node_property_path()
		var target_value: Variant = animator.get_target_to()
		var target_duration: float = selected_durations[animator_index]
		var target_delay: float = selected_delays[animator_index]
		
		match animator.mode:
			Animator.Mode.CHAIN: _tween.chain()
			Animator.Mode.PARALLEL: _tween.parallel()
		
		var property_tweener: PropertyTweener = _tween.tween_property(
			node_reference, node_property_path, target_value, target_duration
			)
		
		if target_delay > 0.0:
			property_tweener.set_delay(target_delay)
		
		if not animator.target_from_current:
			property_tweener.from(animator.get_target_from())
		
		if animator.target_as_relative:
			property_tweener.as_relative()
		
		property_tweener.set_trans(animator.transition_type)
		property_tweener.set_ease(animator.ease_type)
	
	if is_instance_valid(next_player) and next_mode == Animator.Mode.PARALLEL:
		if _has_parallel_next_player_cycle():
			push_warning("Parallel next-player references cannot contain a cycle.")
		
		else:
			next_player.play()


func kill() -> void:
	if _tween == null:
		return
	
	if _tween.is_valid():
		_tween.kill()
	
	_tween = null


func stop() -> void:
	if _tween != null and _tween.is_valid():
		_tween.stop()


func resume() -> void:
	if _tween != null and _tween.is_valid():
		_tween.play()


func reset() -> void:
	kill()
	
	for animator: Animator in _get_animators():
		animator.reset()
#endregion

#region Private Methods
func _ready() -> void:
	_set_data(data)


func _get_animators() -> Array[Animator]:
	var animators: Array[Animator]
	
	for child: Node in get_children():
		if child is Animator:
			animators.append(child as Animator)
	
	return animators


func _has_non_zero_timing(durations: Array[float], delays: Array[float]) -> bool:
	for index: int in range(durations.size()):
		if durations[index] > 0.0 or delays[index] > 0.0:
			return true
	
	return false


func _has_parallel_next_player_cycle() -> bool:
	var current_player: AnimatorPlayer = next_player
	var visited_players: Array[AnimatorPlayer]
	
	while is_instance_valid(current_player):
		if current_player == self or current_player in visited_players:
			return true
		
		visited_players.append(current_player)
		
		if current_player.next_mode != Animator.Mode.PARALLEL:
			return false
		
		current_player = current_player.next_player
	
	return false


func _on_tween_finished() -> void:
	_tween = null
	finished.emit()
	
	if is_instance_valid(next_player) and next_mode == Animator.Mode.CHAIN:
		next_player.play()


func _on_tween_loop_finished(loop_index: int) -> void:
	loop_finished.emit(loop_index)


func _set_data(arg: AnimatorPlayerData) -> void:
	data = AnimatorPlayerData.new() if arg == null else arg
	
	for animator: Animator in _get_animators():
		animator.player = self
		animator.player_data = data
#endregion
