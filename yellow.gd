extends Node2D

@onready var bricks = $bricks
@onready var to_orange = $ToOrange
@onready var to_green = $ToGreen
@onready var to_blue = $ToBlue
@onready var to_purple = $ToPurple
@export var room_name: String

func _ready():
	enter_room()
	SignalBus.connect("drilled", on_drilled)
	
func _on_timer_timeout():
	for exit in [to_orange, to_green, to_blue, to_purple]:
		exit.get_child(0).disabled = false

func enter_room():
	var to_rot = State.current_rotations["yellow"]
	self.rotation_degrees = to_rot
	var pass_through_timer = Timer.new()
	add_child(pass_through_timer)
	pass_through_timer.one_shot = true
	pass_through_timer.start(0.2)
	pass_through_timer.timeout.connect(_on_timer_timeout)

func on_drilled(at: Vector2):
	var used_cells = bricks.get_used_cells()
	for cell_coord in used_cells:
		var tile_id = bricks.get_cell_tile_data(cell_coord)
		print("Cell at " + str(cell_coord) + " has tile ID: " + str(tile_id))
		#print("bricks.local_to_map(player_at) " + str(bricks.local_to_map(cell_coord)))
	print("player_at: ", at)
	var on_brick = bricks.local_to_map(at)
	print("on_brick: ", on_brick)
	var beneath = Vector2(int(on_brick.x), int(on_brick.y+1))
	print("beneath: ", beneath)
	var the_brick = bricks.get_cell_tile_data(beneath)
	print("the_brick: ", the_brick)
	#320/16 = 20
	#240/16 = 15
	if the_brick:
		bricks.set_cell(Vector2(beneath.x, beneath.y), -1)
