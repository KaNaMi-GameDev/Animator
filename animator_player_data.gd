@icon("./resources/icons/animator_player_data.svg")
@tool
class_name AnimatorPlayerData extends Resource

#region Exports
@export var restart_if_running: bool
@export_range(0, 100, 1, "or_greater") var repeat_count: int = 1
@export_range(0.001, 4.0, 0.001, "or_greater") var speed_scale: float = 1.0
@export_range(0.0, 4.0, 0.001, "or_greater") var delay_scale: float = 1.0
@export_range(0.0, 100.0, 0.001, "suffix:%") var chance: float = 100.0
#endregion
