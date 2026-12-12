extends Sprite2D

@export_category("Rotational swaying")
@export var angle_period_s: float = 5.0
@export var max_tilt_deg: float = 5.0

@export_category("X positional swaying")
@export var x_period_s: float = 5.5
@export var x_max_offset: float = 50.0

@export_category("Y positional swaying")
@export var y_period_s: float = 4.5
@export var y_max_offset: float = 50.0

var start_position: Vector2

func _ready() -> void:
	start_position = position

func _process(_delta: float) -> void:
	var time_s: float = Time.get_ticks_msec() * 1e-3
	_process_rotational_swaying(time_s)
	_process_positional_swaying(time_s)

func _process_rotational_swaying(time_s: float) -> void:
	var max_tilt_rad: float = deg_to_rad(max_tilt_deg)
	var tilt_rad: float = max_tilt_rad * sin(time_s * TAU / angle_period_s)
	rotation = tilt_rad

func _process_positional_swaying(time_s: float) -> void:
	var x_offset: float = x_max_offset * sin(time_s * TAU / x_period_s)
	var y_offset: float = y_max_offset * sin(time_s * TAU / y_period_s)
	position = start_position + Vector2(x_offset, y_offset)
