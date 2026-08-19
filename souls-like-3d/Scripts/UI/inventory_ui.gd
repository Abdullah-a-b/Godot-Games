extends CanvasLayer

class_name InventoryUI

signal inventory_toggled(is_shown: bool)
signal on_item_press(item: Mesh, bone_attachment_node_name: String)

const ITEM_PANEL_SCENE = preload("res://Scenes/item_panel.tscn")
var items: Array[Item] = []
var visible_items: Array[Item] = []

@onready var right_hand_panel = %RightHandPanel as ItemPanel
@onready var left_hand_panel = %LeftHandPanel as ItemPanel
@onready var grid_container = %GridContainer as GridContainer
@onready var rig: Rig = get_parent().get_node("Rig") as Rig

func _ready():
	right_hand_panel.on_press.connect(on_slot_pressed.bind(Enums.InventorySlot.RightHand))
	left_hand_panel.on_press.connect(on_slot_pressed.bind(Enums.InventorySlot.LeftHand))

func add_item(item: Item):
	items.append(item)

func toggle():
	visible = !visible
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE if visible == true else Input.MOUSE_MODE_CAPTURED
	inventory_toggled.emit(visible)

func on_slot_pressed(slot_type: Enums.InventorySlot):
	clear_grid()
	visible_items = items.filter(func (i): return i.inventory_slot == slot_type)
	show_items_in_a_grid(visible_items)

func show_items_in_a_grid(items_to_show: Array[Item]):
	for item in items_to_show:
		var item_panel = ITEM_PANEL_SCENE.instantiate()
		item_panel.item_text = item.name
		item_panel.texture = item.image
		item_panel.on_press.connect(on_inventory_item_press.bind(item.mesh, item.bone_attachment_name))
		grid_container.add_child(item_panel)

func clear_grid():
	for child in grid_container.get_children():
		grid_container.remove_child(child)
		child.queue_free()

func on_inventory_item_press(mesh: Mesh, bone_attachment_node_name: String):
	on_item_press.emit(mesh, bone_attachment_node_name)
