class_name Block
extends Node2D

signal on_stop_falling()

var fall_speed: float = 0.9
var falling_direction: Vector2 = Vector2.DOWN
var step: int = 32
var can_move: bool = true
var exclude_list: Array
var space_state


func _ready() -> void:
	space_state = get_world_2d().direct_space_state
	for kub: Kub in $Kubs.get_children():
		exclude_list.append(kub.find_child("Area2D").get_rid())
		
	$Timer.start(fall_speed)


func _on_timer_timeout() -> void:
	fall()
	$Timer.start(fall_speed) # Запускаем таймер заново. 


func fall()->void:
	if can_move:
		global_position += step * falling_direction


func _process(_delta):
	if Input.is_action_just_pressed("ui_up"):
		_rotate_left()
	if Input.is_action_just_pressed("ui_left"):
		_move_left()
	if Input.is_action_just_pressed("ui_right"):
		_move_right()
	if Input.is_action_just_pressed("ui_down"):
		_move_dawn()
	#if Input.is_action_just_released("ui_down"):
		#_move_dawn_stop()
	#if Input.is_action_just_pressed("ui_cancel"):
		#on_pause.emit() # Подаем сигнал паузы


func _physics_process(delta):
	if can_move:
		for kub: Kub in $Kubs.get_children():
			check_collision(kub.global_position, kub.global_position + step * falling_direction)


func check_collision(start_position: Vector2, end_position: Vector2) -> void:
	var query = PhysicsRayQueryParameters2D.create(start_position, end_position)
	query.exclude = exclude_list
	query.collide_with_areas = true
	var result = space_state.intersect_ray(query)
	if result:
		if result.collider.name == 'Floor':
			var hit_object = result.collider.name  # получаем узел-коллайдер
			#var object_name = hit_object.name  # получаем имя узла
			print("Пересечение с объектом: ", hit_object)
			#print("Пересечение с объектом: ", object_name) 
			
			can_move = false
			$Timer.stop()
			on_stop_falling.emit()
		else:
			pass
	else:
		can_move = true


func _rotate_left() -> void:
	rotate(-PI/2)
	#if hit_limits():
		#_rotate_right()


func _move_left() -> void:
	global_position += step * Vector2.LEFT
	#if hit_limits():
		#_move_right()


func _move_right() -> void:
	global_position += step * Vector2.RIGHT
	#if hit_limits():
		#_move_left()


func _move_dawn() -> void:
	#fall_speed_old = fall_speed
	#fall_speed = 0.05
	pass
