class_name WeaponData
extends Resource

@export var weapon_name: String = 'test_sword'
@export var weapon_offset = {"x": 0.0, "y": 0.0}

@export_group("Collision")
@export var texture: Texture2D
@export var shape := "CapsuleShape2D"
@export var radi := 5.0
@export var height := 10.0
@export var offset := {"x": 0.0, "y": 0.0}

@export_group("Stats")
@export var damage: int = 5
@export var swing_duration: float = 0.18
@export var sweep_degrees: float = 120.0

@export_group("Inventory")
@export var icon: Texture2D
@export var stack_limit := 1
