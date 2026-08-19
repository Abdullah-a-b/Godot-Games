extends Node

class_name InteractionHandler

var intractable

const INTERACTION_ONE_SHOT_REQUEST = "parameters/OneShotInteraction/request"

@onready var inventory_ui = $"../InventoryUI" as InventoryUI
@onready var interaction_ui = $"../InteractionUI" as InteractionUI
@onready var animation_tree = $"../AnimationTree"

func toggle_interaction(is_enabled: bool, intractable):
	if is_enabled:
		interaction_ui.set_interaction_label_text("Press F To Interact")
	else:
		interaction_ui.hide()
	if intractable && intractable.has_signal("picked_up") && !intractable.picked_up.is_connected(on_item_pickup):
		intractable.picked_up.connect(on_item_pickup)
	elif self.intractable && self.intractable.has_signal("picked_up") && self.intractable.picked_up.is_connected(on_item_pickup):
		self.intractable.picked_up.disconnect(on_item_pickup)
	self.intractable = intractable
		

func _input(event):
	if Input.is_action_just_pressed("interact"):
		if intractable && intractable.has_method("interact"):
			intractable.interact()
			animation_tree.set(INTERACTION_ONE_SHOT_REQUEST, AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)

func clear_interactable():
	if intractable:
		intractable.queue_free()

func on_item_pickup(item):
	inventory_ui.add_item(item)
