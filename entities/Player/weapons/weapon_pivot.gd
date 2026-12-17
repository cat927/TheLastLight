extends Marker2D

@export var current_weapon: WeaponData

@onready var sprite: Sprite2D = $SwordSprite2D
@onready var hitbox_shape: CollisionShape2D = $Hitbox/CollisionShape2D

var newer_weapon := false

func _ready():
	equip_weapon(current_weapon)
	sprite.hide()
	hitbox_shape.disabled = true

func equip_weapon(new_weapon: WeaponData):
	if !new_weapon:
		push_warning("Called equipt_weapon() without a valid input")
		return
	current_weapon = new_weapon
	position.x = current_weapon.weapon_offset.get("x")
	position.y = current_weapon.weapon_offset.get("y")
	sprite.texture = current_weapon.texture


func _swing():
	if current_weapon:
		sprite.show()
		hitbox_shape.set_deferred("disabled", false)
		var direction: Vector2 = get_global_mouse_position() - self.global_position
		var center_angle: float = direction.angle()
		var half_sweep: float = deg_to_rad(current_weapon.sweep_degrees) / 2.0
		var start_angle = center_angle - half_sweep
		var end_angle: float = center_angle + half_sweep
		global_rotation = start_angle
		var tween := create_tween()
		tween.set_trans(Tween.TRANS_CUBIC)
		tween.set_ease(Tween.EASE_OUT)
		#tween.tween_property(self, "global_rotation", end_angle, swing_duration)
		%Player.attacking = false
