class_name MoveDamageClass extends Resource
## Data container for move damage class.
## 
## Damage classes moves can have, e.g. physical, special, or non-damaging.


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
	]
}


func set_data(id: int = 0, _name: String = "", descriptions: Array = [], moves: Array = []) -> void:

	data = {
		"id": id,
		"name": _name,
		"descriptions": descriptions,
		"moves": moves
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.MOVE_DAMAGE_CLASS.
func get_query() -> int:
	return Data.MOVE_DAMAGE_CLASS
