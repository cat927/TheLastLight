extends Marker2D

@export var current_weapon: WeaponData

@onready var sprite: Sprite2D = $SwordSprite2D
@onready var hitbox_shape: CollisionShape2D = $Hitbox/CollisionShape2D

func _ready():
	if hitbox_shape.shape:
		hitbox_shape.shape = hitbox_shape.shape.duplicate()
	equip_weapon(current_weapon)
	sprite.hide()
	hitbox_shape.disabled = true

func equip_weapon(new_weapon: WeaponData):
	current_weapon = new_weapon
	sprite.texture = new_weapon.texture
	
	sprite.position.x = new_weapon.blade_length / 2.0
	
	if hitbox_shape.shape is CapsuleShape2D:
		hitbox_shape.shape.height = new_weapon.blade_length
		hitbox_shape.position.x = new_weapon.blade_length / 2.0

func _swing():
	sprite.show()
	hitbox_shape.set_deferred("disabled", false)
	await get_tree().create_timer(1.0).timeout
	sprite.hide()
	hitbox_shape.set_deferred('disabled', true)
	%Player.attacking = false
	
