extends Node

signal level_new(new_level)

var has_entered = false

var current_player_username = ""

var selected_ship = 'character1'

var max_ex = 23000
var ex = 0
var level = 0
var coin = 0

func _ready():
	if level >= 9:
		level = 8
		save_level()

func update_coin(new_coin):
	coin = new_coin

func save_level():
	var file = FileAccess.open("user://level.dat" , FileAccess.WRITE)
	file.store_var(level)

var items = {
	0: {
		"Name" : "character1",
		"Cost" : 0,
		"Level" : 0,
	},
	1: {
		"Name" : "character2",
		"Cost" : 100,
		"Level" : 1,
	},
	2: {
		"Name" : "character3",
		"Cost" : 150,
		"Level" : 2,
	},
	3: {
		"Name" : "character4",
		"Cost" : 180,
		"Level" : 3,
	},
	4: {
		"Name" : "character5",
		"Cost" : 230,
		"Level" : 4,
	},
	5: {
		"Name" : "character6",
		"Cost" : 300,
		"Level" : 5,
	},
	6: {
		"Name" : "character7",
		"Cost" : 350,
		"Level" : 6,
	},
	7: {
		"Name" : "character8",
		"Cost" : 400,
		"Level" : 7,
	},
	8: {
		"Name" : "character9",
		"Cost" : 450,
		"Level" : 8,
	},
}
