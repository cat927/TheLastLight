extends Marker2D

@export var current_weapon: WeaponData

@onready var sprite: Sprite2D = $SwordSprite2D
@onready var hitbox_shape: CollisionShape2D = $Hitbox/CollisionShape2D

func _ready():
	equip_weapon(current_weapon)
	sprite.hide()
	hitbox_shape.disabled = true

func equip_weapon(new_weapon: WeaponData):
	if !new_weapon:
		push_warning("Called equipt_weapon() without a valid input")
		return

func _swing():
	if current_weapon:
		position.x = current_weapon.weapon_offset.get("x")
		position.y = current_weapon.weapon_offset.get("y")
		sprite.show()
		hitbox_shape.set_deferred("disabled", false)
		await get_tree().create_timer(1.0).timeout
		sprite.hide()
		hitbox_shape.set_deferred('disabled', true)
		%Player.attacking = false
	
