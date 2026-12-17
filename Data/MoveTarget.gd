class_name MoveTarget extends Resource
## Data container for move target.
## 
## Targets moves can be directed at during battle. Targets can be Pokémon, environments or even other moves.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"descriptions": [
		{
			"description": "",
			"language": {
				"name": "",
				"url": ""
			}
		}
	],
	"moves": [
		{
			"name": "",
			"url": ""
		}
	],
	"names": [
		{
			"name": "",
			"language": {
				"name": "",
				"url": ""
			}
		}
	]
}


func set_data(id: int = 0, _name: String = "", descriptions: Array = [], moves: Array = [], names: Array = []) -> void:

	data = {
		"id": id,
		"name": _name,
		"descriptions": descriptions,
		"moves": moves,
		"names": names
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.MOVE_TARGET.
func get_query() -> int:
	return Data.MOVE_TARGET
