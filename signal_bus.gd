extends Node

signal room_change(from: String, to: String)
signal drilled(at: Vector2)

func _ready():
	connect("room_change", on_room_change)
	connect("drilled", on_drilled)


func on_room_change(from, to):
	print("Room changed from ", from.to_lower(), " to ", to.to_lower())
	State.apply_rotations(from, to)
	
func on_drilled(at: Vector2):
	print("Drilled at: ", at)
