extends Panel

class_name ItemPanel

signal on_press

@export var item_text: String
@export var texture: Texture

@onready var texture_rect = $VBoxContainer/TextureRect
@onready var label = $VBoxContainer/Label

func _ready():
	texture_rect.texture = texture
	label.text = item_text

func on_button_press():
	on_press.emit()
