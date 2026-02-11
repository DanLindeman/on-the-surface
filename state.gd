extends Node

@onready var player_rotation = 0
@onready var static_lookup = {
	"red": {
		"green": 0,
		"orange": 0, 
		"blue": 0, 
		"purple": 0
	},
	"orange": {
		"red": 0, 
		"yellow": 0, 
		"blue": 90, 
		"purple": -90
	},
	"yellow": {
		"orange": 0, 
		"green": 0, 
		"blue": 180, 
		"purple": 180
	},
	"green": {
		"yellow": 0, 
		"red": 0, 
		"blue": 90, 
		"purple": -90
	},
	"blue": {
		"green": -90, 
		"orange": 90, 
		"yellow": 180, 
		"red": 0
	},
	"purple": {
		"green": 90, 
		"orange": -90, 
		"red": 0, 
		"yellow": 180
	},
}

@onready var rotation_lookup = {
	"red": {
		"green": {
			"red": 0,
			"orange": 0,
			"yellow": 0,
			"green": 0,
			"blue": 90,
			"purple": -90,
		},
		"orange": {
			"red": 0,
			"orange": 0,
			"yellow": 0,
			"green": 0,
			"blue": -90,
			"purple": 90,
		}, 
		"blue": {
			"red": 0,
			"orange": 90,
			"yellow": 180,
			"green": -90,
			"blue": 0,
			"purple": 0,
		}, 
		"purple": {
			"red": 0,
			"orange": -90,
			"yellow": 180,
			"green": 90,
			"blue": 0,
			"purple": 0,
		}
	},
	"orange": {
		"red": {
			"red": 0,
			"orange": 0,
			"yellow": 0,
			"green": 0,
			"blue": 90,
			"purple": -90,
		}, 
		"yellow": {
			"red": 0,
			"orange": 0,
			"yellow": 0,
			"green": 0,
			"blue": -90,
			"purple": 90,
		}, 
		"blue": {
			"red": -90,
			"orange": 0,
			"yellow": 270, # was 90 -> 270
			"green": 0,
			"blue": 0,
			"purple": 0,
		}, 
		"purple": {
			"red": 90,
			"orange": 0,
			"yellow": -270, # was 90 -> -270
			"green": 0, # speculative
			"blue": 0,
			"purple": 0,
		}
	},
	"yellow": {
		"orange": {
			"red": 0,
			"orange": 0,
			"yellow": 0,
			"green": 0,
			"blue": 90,
			"purple": -90,
		}, 
		"green": {
			"red": 0,
			"orange": 0,
			"yellow": 0,
			"green": 0,
			"blue": -90,
			"purple": 90,
		}, 
		"blue": {
			"red": 0,
			"orange": -90,
			"yellow": 180,
			"green": 90,
			"blue": 0,
			"purple": 0,
		}, 
		"purple": {
			"red": 0,
			"orange": 90,
			"yellow": 180,
			"green": -90,
			"blue": 0,
			"purple": 0,
		}
	},
	"green": {
		"yellow": {
			"red": 0,
			"orange": 0,
			"yellow": 0,
			"green": 0,
			"blue": 90,
			"purple": -90,
		}, 
		"red": {
			"red": 0,
			"orange": 0,
			"yellow": 0,
			"green": 0,
			"blue": -90,
			"purple": 90,
		}, 
		"blue": {
			"red": 90,
			"orange": 0,
			"yellow": -270, # was -90 -> -270
			"green": 0,
			"blue": 0,
			"purple": 0,
		}, 
		"purple": {
			"red": -90,
			"orange": 180,
			"yellow": 270, # was 90 -> 270
			"green": 0,
			"blue": 0,
			"purple": 0,
		}
	},
	"blue": {
		"green": {
			"red": -90,
			"orange": 0,
			"yellow": 90,
			"green": 0,
			"blue": 0,
			"purple": 0,
		}, 
		"orange": {
			"red": 90,
			"orange": 0,
			"yellow": -90,
			"green": 0,
			"blue": 0,
			"purple": 0,
		}, 
		"yellow": {
			"red": 0,
			"orange": 90,
			"yellow": 0,
			"green": -90,
			"blue": 0,
			"purple": 0,
		}, 
		"red": {
			"red": 0,
			"orange": -90,
			"yellow": 0,
			"green": 90,
			"blue": 0,
			"purple": 0,
		}
	},
	"purple": {
		"green": {
			"red": 90,
			"orange": 0,
			"yellow": -90,
			"green": 0,
			"blue": 0,
			"purple": 0,
		}, 
		"orange": {
			"red": -90,
			"orange": 0,
			"yellow": 90,
			"green": 0,
			"blue": 0,
			"purple": 0,
		}, 
		"red": {
			"red": 0,
			"orange": 90,
			"yellow": 0,
			"green": -90,
			"blue": 0,
			"purple": 0,
		}, 
		"yellow": {
			"red": 0,
			"orange": -90,
			"yellow": 0,
			"green": 90,
			"blue": 0,
			"purple": 0,
		}
	},
}

# I don't know that zeros is correct for all starting rotations but lets go with it
@onready var current_rotations = {
	"red": 0,
	"orange": 0,
	"yellow": 0,
	"green": 0,
	"blue": 0,
	"purple": 0,
}

func apply_rotations(from: String, to: String):
	player_rotation = add_degrees_wrapped(player_rotation, static_lookup[from.to_lower()][to.to_lower()])
	print("player_rotation: ", player_rotation)
	#var destination_relative_rotation = static_lookup[from.to_lower()][to.to_lower()]
	#print("destination_relative_rotation: ", destination_relative_rotation)
	#current_rotations[to.to_lower()] = add_degrees_wrapped(player_rotation, destination_relative_rotation)
	
	for neighbor in static_lookup[from.to_lower()]:
		print()
	
	for room in current_rotations:
		var should_rotate = add_degrees_wrapped(current_rotations[room], rotation_lookup[from.to_lower()][to.to_lower()][room])
		#var should_rotate = add_degrees_wrapped(current_rotations[room], static_lookup[from.to_lower()][to.to_lower()])
		
		current_rotations[room] = should_rotate
	print(current_rotations)

func add_degrees_wrapped(current_angle, degrees_to_add):
	var new_angle = current_angle + degrees_to_add
	return (new_angle % 360 + 360) % 360
