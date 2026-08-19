extends CanvasLayer

class_name Shop

signal coin(new_coin)

@onready var visible_ship = $Control/AnimSprite
var index = 0;
var owned_ships = ['character1']
var selected_vehicle = null;

func set_ui_text():
	$Control/panelCoin/Coin.text = "Coins: " + str(Global.coin) if Global.coin > 0 else "Coins: " + str(0);
	$Control/panelXP/Current_Level.text = "Level: " + str(Global.level) if Global.level > 0 and Global.level != 9 else "Level: " + str(0);

func set_ship_details(ship_id):
	var cost = str(Global.items[ship_id]["Cost"]) ;
	var level = str (Global.items[ship_id]["Level"]);
	$Control/Cost.text = "Cost: " + cost;
	$Control/Level.text = "Level: " + level;

func handle_buttons():
	var can_buy = get_buy_status();
	var has_ship = owned_ships.has(Global.items[index]['Name'])
	
	$Control/Next.disabled = true if index == Global.items.size() - 1 else false;
	$Control/Prev.disabled = true if index == 0 else false;
	$Control/Next/Right.modulate = Color(1, 1, 1, 0.35) if index == Global.items.size() - 1 else Color(1, 1, 1, 1)
	$Control/Prev/Left.modulate = Color(1, 1, 1, 0.35) if index == 0 else Color(1, 1, 1, 1)
	
	# make sure buy button is not disabled even if we had already bought the vehicle 
	$Control/Buy.disabled = false if can_buy or has_ship  else true;
	
	if has_ship:
		$Control/Buy.text = 'selected' if selected_vehicle == Global.items[index]['Name'] else 'select'
	else:
		$Control/Buy.text = 'buy'
	
	if $Control/Buy.disabled == true:
		$Control/Buy.modulate = Color(1, 0, 0)
	else:
		$Control/Buy.modulate = Color(1, 1, 1)

func _ready():
	Global.level_new.connect(_on_new_level)
	load_level()
	load_skin()
	load_coin()
	selected_vehicle = Global.selected_ship;
	visible_ship.play(Global.items[index]["Name"])
	selected_vehicle = Global.selected_ship;
	set_ui_text();
	set_ship_details(index)
	handle_buttons()
	coin.connect(_on_new_coin)
	Global.level_new.connect(_on_change_level)

func _on_close_pressed():
	get_node("Anim").play("TransOut")

func _on_anim_animation_finished(anim_name):
	if anim_name == "TransOut":
		$".".visible = false

func _on_next_pressed():
	if InputEventScreenTouch:
		$Control/Next.scale = Vector2(2.5, 2.5)
		index += 1;
		index = clamp(index, 0, 8)
		set_ship_details(index)
		visible_ship.play(Global.items[index]['Name'])
		handle_buttons();
		await get_tree().create_timer(0.1).timeout
		$Control/Next.scale = Vector2(3, 3)

func _on_prev_pressed():
	if InputEventScreenTouch:
		$Control/Prev.scale = Vector2(2.5, 2.5)
		index -= 1;
		index = clamp(index, 0, 8)
		set_ship_details(index)
		visible_ship.play(Global.items[index]['Name'])
		handle_buttons()
		await get_tree().create_timer(0.1).timeout
		$Control/Prev.scale = Vector2(3, 3)

func _on_buy_pressed():
	# if we have the ship we selected else we buy it;
	if owned_ships.has(Global.items[index]['Name']) == true:
		$Control/Buy.text = 'selected'
		selected_vehicle = Global.items[index]['Name'];
		save_skin()
		Global.selected_ship = Global.items[index]['Name']
		return;
	
	var _can_buy = get_buy_status()
	if _can_buy:
	#
		var player = preload("res://scripts/Player.gd")
		var p = player.new()
		var new_coin = (Global.coin - Global.items[index]['Cost'])
		Global.update_coin(new_coin)
		p.save_coin()
		coin.emit(new_coin)
	#
		var selected_ship = Global.items[index]['Name'];
		owned_ships.append(selected_ship)
	# after we buy, the default it to offer 'select' option;
		$Control/Buy.text = 'select';
		save_skin()

func _on_new_coin(new_coin):
	$Control/panelCoin/Coin.text = "Coins: " + str(new_coin)

func _on_new_level(new_level):
	$Control/panelXP/Current_Level.text = "Level: " + str(new_level)

func get_buy_status():
	var has_enough_score = Global.level >= Global.items[index]["Level"];
	var has_enough_coins = Global.coin >= Global.items[index]['Cost'];
	return true if has_enough_score and has_enough_coins else false;

func save_skin():
	var save_sk = FileAccess.open("user://skin.dat", FileAccess.WRITE)
	var database = {
		'owned_ships': owned_ships,
		'selected_vehicle': selected_vehicle,
	}
	save_sk.store_var(database)

func load_skin():
	var save_sk = FileAccess.open("user://skin.dat", FileAccess.READ)
	if save_sk != null:
		var database = save_sk.get_var()
		owned_ships = database.owned_ships
		selected_vehicle = database.selected_vehicle
		Global.selected_ship = database.selected_vehicle
	else:
		selected_vehicle = Global.selected_ship;

func load_level():
	var file = FileAccess.open("user://level.dat" , FileAccess.READ)
	if file != null:
		Global.level = file.get_var()
	else:
		Global.level = 0

func load_coin():
	var file = FileAccess.open("user://coin.dat" , FileAccess.READ)
	if file != null:
		Global.coin = file.get_var()
	else:
		Global.coin = 0

func _on_change_level(new_level):
	$Control/panelXP/Current_Level.text = "Level: " + str(new_level)
