extends Area2D

@export var to: String
@export var from: String

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		SignalBus.room_change.emit(from, to)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		pass
