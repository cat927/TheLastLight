extends CharacterBody2D

@export var TARGET_NAME: String = "Player"
var target: Node
@onready var sprite: AnimatedSprite2D = $Sprite2D

@export_group("Walk")
@export var SPEED: float = 25.0
@export var MAX_SPEED: float = 100.0

@export_group("Attack")
@export var ATTACK_CD: float = 1.0
@export var ATTACK_TIME: float = 0.2
@export var ATTACK_DMG: int = 1
var attack_timer = 0.0
var bite_time = 0.0

@export_group("Range")
@onready var visual: Area2D = $Visual
@export var visual_radius := 300

@onready var attack_range: Area2D = $"Attack Range"

@onready var attack: Area2D = $Attack
@export var attack_radius := 30
@export var attack_arc_deg := 90

const spawn_path = "Moths"
var type = "base"

enum Mode { IDLE, VISUAL, TRY_ATTACK, ATTACK }
var mode : Mode = Mode.IDLE

func _on_target_entered(body: Node2D, target_mode: Mode):
	#if body.is_in_group(TARGET_NAME):
	mode = target_mode
	
func play_animation(animation: String, time: float):
	sprite.sprite_frames.set_animation_speed(animation, sprite.sprite_frames.get_frame_count(animation) / time)
	sprite.play(animation)

func _ready():
	target = get_tree().current_scene.find_child(TARGET_NAME, true, false)
	visual.body_entered.connect(_on_target_entered.bind(Mode.VISUAL))
	visual.body_exited.connect(_on_target_entered.bind(Mode.IDLE))
	attack_range.body_entered.connect(_on_target_entered.bind(Mode.TRY_ATTACK))
	var attackHB = attack.get_node("Hitbox") as CollisionShape2D
	attackHB.shape = MothAttackShape.cone(attack_radius, attack_arc_deg, 0, 8)
	var visualHB = visual.get_node("Hitbox") as CollisionShape2D
	visualHB.shape = MothAttackShape.circle(visual_radius)
	var attack_rangeHB = attack_range.get_node("Hitbox") as CollisionShape2D
	attack_rangeHB.shape = MothAttackShape.circle(attack_radius)
	play_animation("idle", 6)
	# attack.body_entered.connect(_on_target_entered.bind(Mode.ATTACK))

func _physics_process(delta):
	if mode == Mode.TRY_ATTACK and attack_timer <= 0: # Attack
		attack_timer = ATTACK_TIME + ATTACK_CD # Start attack
		#get_tree().quit()
		sprite.flip_h = (((int(get_angle_to(target.position)) + 90)) % 180 < 0) #BROKEN FIX THIS
		print(attack.rotation_degrees)
		play_animation("bite", ATTACK_TIME)
		bite_time = 3 / sprite.sprite_frames.get_animation_speed("bite")
	elif attack_timer > ATTACK_CD + bite_time: # Attack animation
		attack_timer -= delta
		if attack_timer <= ATTACK_CD + bite_time: # Finished animation, check if player can still be attacked
			attack.look_at(target.position)
			if attack.overlaps_body(target):
				global.health -= ATTACK_DMG
	elif attack_timer > ATTACK_CD:
		attack_timer -= delta
	else:
		var attack = attack_timer
		attack_timer -= delta
		if not attack_range.overlaps_body(target) and attack_timer * attack < 0:
			if visual.overlaps_body(target):
				mode = Mode.VISUAL
				#play_animation("walk", 8)
			else:
				mode = Mode.IDLE
				#play_animation("idle", 6)
		if mode == Mode.VISUAL:
			play_animation("walk", 0.5)
			#look_at(target.global_position)
			if velocity.length() < MAX_SPEED: # Not moving at top speed?
				var targetSpeed = velocity.length() + SPEED # Velocity after accelerating
				if targetSpeed > MAX_SPEED and targetSpeed < MAX_SPEED + SPEED: # Moving past top speed, but still within a value collected from walking?
					targetSpeed = MAX_SPEED - velocity.length() # Add only velocity needed to get to exactly top speed
				else:
					targetSpeed = SPEED # Accelerate as fast as possible
				velocity += (target.global_position - global_position).normalized() * targetSpeed # Accelerate based on speed calculated and direction to target
		else:
			play_animation("idle", 1)
	var speed = velocity.length()
	if speed > 0:
		speed = move_toward(speed, 0, SPEED / 2)
		velocity = velocity.normalized() * speed
	if velocity.x != 0:
		sprite.flip_h = (velocity.x < 0)
	move_and_slide()
