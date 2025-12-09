extends Node2D

@onready var bricks = $bricks
@onready var to_orange = $ToOrange
@onready var to_green = $ToGreen
@onready var to_blue = $ToBlue
@onready var to_purple = $ToPurple
@export var room_name: String

func _ready():
	enter_room()
	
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
