extends Node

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
			"yellow": 0,
			"green": -90,
			"blue": 0,
			"purple": 0,
		}, 
		"purple": {
			"red": 0,
			"orange": -90,
			"yellow": 0,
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
			"yellow": 0,
			"green": 90,
			"blue": 0,
			"purple": 0,
		}, 
		"purple": {
			"red": 90,
			"orange": 0,
			"yellow": 0, # somehow I set to 90 before
			"green": -90,
			"blue": 0, # somehow I set to 90 before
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
			"yellow": 0,
			"green": 90,
			"blue": 0,
			"purple": 0,
		}, 
		"purple": {
			"red": 0,
			"orange": 90,
			"yellow": 0,
			"green": -90,
			"blue": 0,
			"purple": 0,
		}
	},
	"green": {
		"yellow": {
			"red": 0,
			"orange": 0,
			"yellow": 0, # 180 I don't think this is right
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
			"yellow": -90,
			"green": 0,
			"blue": 0,
			"purple": 0,
		}, 
		"purple": {
			"red": -90,
			"orange": 0,
			"yellow": 90,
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
			"red": -90,
			"orange": 0,
			"yellow": 90,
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

# TODO: It's interesting because the rooms aren't rotating, it's actually the player
func apply_rotations(from: String, to: String):
	for room in ["red", "orange", "yellow", "green", "blue", "purple"]:
		var should_rotate = add_degrees_wrapped(current_rotations[room], rotation_lookup[from.to_lower()][to.to_lower()][room])
		#print("room: ", room, " should rotate: ", should_rotate)
		current_rotations[room] = should_rotate
	
	print(current_rotations)

func add_degrees_wrapped(current_angle, degrees_to_add):
	var new_angle = current_angle + degrees_to_add
	return (new_angle % 360 + 360) % 360
