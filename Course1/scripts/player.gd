extends CharacterBody2D

@export var speed: float = 180.0
@export var jump_velocity: float = -320.0
@export var gravity: float = 900.0
@export var coyote_time: float = 0.15
@export var jump_buffer: float = 0.15
@export var air_control: float = 0.6

var _coyote_timer: float = 0.0
var _jump_buffer_timer: float = 0.0

func _physics_process(delta: float) -> void:
	var input_dir := Input.get_axis("ui_left", "ui_right")

	# 水平速度：地面加速快，空中較慢
	var target_speed := input_dir * speed
	var accel := speed * 10.0 * (1.0 if is_on_floor() else air_control)
	velocity.x = move_toward(velocity.x, target_speed, accel * delta)

	# 垂直：重力 + 滯空時間
	if not is_on_floor():
		_coyote_timer = max(_coyote_timer - delta, -1.0)
		velocity.y += gravity * delta
	else:
		_coyote_timer = coyote_time
		if velocity.y > 0.0:
			velocity.y = 0.0

	# 跳躍緩衝
	if Input.is_action_just_pressed("ui_accept"):
		_jump_buffer_timer = jump_buffer
	else:
		_jump_buffer_timer = max(_jump_buffer_timer - delta, -1.0)

	# 符合條件就跳
	if _jump_buffer_timer > 0.0 and (is_on_floor() or _coyote_timer > 0.0):
		velocity.y = jump_velocity
		_jump_buffer_timer = -1.0
		_coyote_timer = 0.0

	move_and_slide()
