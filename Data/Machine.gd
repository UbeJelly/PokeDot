class_name Machine extends Resource
## Data container for machine.
## 
## Machines are the representation of items that teach moves to Pokémon. They vary from version to version, so it is not certain that one specific TM or HM corresponds to a single Machine.


@export var data: Dictionary = {
	"id": 0,
	"item": {
		"name": "",
		"url": ""
	},
	"move": {
		"name": "",
		"url": ""
	},
	"version_group": {
		"name": "",
		"url": ""
	}
}


func set_data(id: int = 0, item: Dictionary = {}, move: Dictionary = {}, version_group: Dictionary = {}) -> void:
	data = {
		"id": id,
		"item": item,
		"move": move,
		"version_group": version_group
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.MACHINE.
func get_query() -> int:
	return Data.MACHINE
