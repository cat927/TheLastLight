extends Marker2D

@export var current_weapon: WeaponData

@onready var sprite: Sprite2D = $SwordSprite
@onready var hitbox_shape: CollisionShape2D = $Hitbox/CollisionShape2D

func _ready():
	if current_weapon != null:
		equip_weapon(current_weapon)

func equip_weapon(new_weapon: WeaponData):
	current_weapon = new_weapon
	sprite.texture = new_weapon.texture
	
	sprite.position.x = new_weapon.blade_length / 2.0
	
	if hitbox_shape.shape is CapsuleShape2D:
		hitbox_shape.shape.height = new_weapon.blade_length
		hitbox_shape.position.x = new_weapon.blade_length / 2.0

func _swing():
	pass
