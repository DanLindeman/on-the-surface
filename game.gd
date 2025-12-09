extends HBoxContainer

@export var start: PackedScene
@onready var game_viewport = $SubViewportContainer/SubViewport
@onready var player = $SubViewportContainer/SubViewport/player

var Red = preload("res://Red.tscn")
var Orange = preload("res://Orange.tscn")
var Yellow = preload("res://Yellow.tscn")
var Green = preload("res://Green.tscn")
var Blue = preload("res://Blue.tscn")
var Purple = preload("res://Purple.tscn")

var scenes = {
	"Red": Red,
	"Orange": Orange,
	"Yellow": Yellow,
	"Green": Green,
	"Blue": Blue,
	"Purple": Purple
}

func _ready():
	SignalBus.connect("room_change", on_room_change)
	#SignalBus.connect("drilled", on_drilled)
	var o = start.instantiate()
	game_viewport.add_child(o)

func on_room_change(from, to):
	var target = scenes[to]
	var t = target.instantiate()
	var current = game_viewport.get_children()[-1]
	game_viewport.add_child(t)
	var load_postition = t.find_child("To"+from).get_child(1).global_position
	player.global_position = load_postition
	game_viewport.remove_child(current)
	current.queue_free()
