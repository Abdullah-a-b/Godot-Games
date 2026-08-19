extends Node3D

class_name Rig

@onready var inventory_ui = $"../InventoryUI" as InventoryUI

var is_attacking = false
var is_blocking = false

func _ready():
	inventory_ui.on_item_press.connect(item_pressed)

func item_pressed(mesh: Mesh, bone_attachment_node_name: String):
	var attachment_node = get_node("Skeleton3D/" + bone_attachment_node_name)
	var sword1 = get_node("Skeleton3D/1H_Sword")
	
	if !attachment_node:
		return
	
	var meshInstance = MeshInstance3D.new()
	meshInstance.mesh = mesh
	meshInstance.name = bone_attachment_node_name
	attachment_node.add_child(meshInstance)
	
	var area = Area3D.new()
	area.name = "Area3D"
	meshInstance.add_child(area)
	
	area.collision_layer = 8
	area.collision_mask = 16
	
	var collision = CollisionShape3D.new()
	collision.name = "CollisionShape3D"
	
	if bone_attachment_node_name == "1H_Sword":
		collision.shape = preload("res://Assets/KayKit_Adventurers_1.0_FREE/Collisions/sword_1handed_collision.tres")
	
	if bone_attachment_node_name == "Badge_Shield":
		collision.shape = preload("res://Assets/KayKit_Adventurers_1.0_FREE/Collisions/shield_badge_collision.tres")
	
	if bone_attachment_node_name == "Round_Shield":
		collision.shape = preload("res://Assets/KayKit_Adventurers_1.0_FREE/Collisions/round_badge_collision.tres")
	
	area.add_child(collision)
	
	if sword1.has_node(bone_attachment_node_name):
		is_attacking = true
	elif attachment_node.has_node(bone_attachment_node_name):
		is_blocking = true
