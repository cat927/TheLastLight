#Weapon
# Programer: Lucky
#Dash
# Programer: Flame

#Last Updated: 12/3/2026

extends CharacterBody2D
@export_group('Dash')
@export var DASH_CD = 2.0
@export var DASH_SPEED = 450.0
@export var DASH_TIME = 0.15

<<<<<<< HEAD
@export var SPEED = 50.0
@export var MAX_SPEED = 150.0
@export var DASH_CD = 2.0
@export var DASH_SPEED = 450.0
@export var DASH_TIME = 0.15
=======
@export_group('Walk')
@export var SPEED = 50.0
@export var MAX_SPEED = 150.0
>>>>>>> 2f7506686a900280b7602f5d54e4bf536fb088de

@onready var mouse_pos := get_global_mouse_position()
var dash_timer = 0.0
var vel_slide = true

@onready var player_graphics := $AnimatedSprite2D
@onready var weapon_sprite := $pivot

var attacking: bool = false

func _physics_process(delta):
	if global.health <= 0:
		self.position = Vector2(0, 0)
	else:
		if Input.is_action_just_pressed("right_mouse") and dash_timer <= 0.0:
			velocity.x = Vector2(position).direction_to(get_global_mouse_position()).x * DASH_SPEED
			velocity.y = Vector2(position).direction_to(get_global_mouse_position()).y * DASH_SPEED
			dash_timer = DASH_TIME + DASH_CD
		if dash_timer > DASH_CD:
			dash_timer -= delta
			player_graphics.flip_h = (sign(velocity.x) - 1) / -2
			vel_slide = false
		else:
			vel_slide = true
			if dash_timer > 0.0:
				dash_timer = clamp(dash_timer - delta, 0.0, 9999.0)
			var hori = Input.get_axis("left", "right")
			var vert = Input.get_axis("up", "down")
			var diag = 1.0
			if vert and hori:
					diag = sin(deg_to_rad(45))
			if hori and abs(velocity.x) <= MAX_SPEED:
				if round(hori) != 0:
					player_graphics.flip_h = (((round(hori) + 1) / 2) - 1) * -1
				velocity.x += hori * SPEED * diag
			else:
				pass
				#velocity.x = move_toward(velocity.x, 0, SPEED / 2)
			if vert and abs(velocity.y) <= MAX_SPEED:
				velocity.y += vert * SPEED * diag
			else:
				pass
				#velocity.y = move_toward(velocity.y, 0, SPEED / 2)
	if vel_slide:
		var speed = velocity.length()
		if speed > 0:
			speed = move_toward(speed, 0, SPEED / 2)
			velocity = velocity.normalized() * speed
	move_and_slide()

func _unhandled_input(event):
	if event.is_action_pressed("left_mouse"):
		if !attacking:
			weapon_sprite._swing()
			attacking = true
			
