class_name MoveCategory extends Resource
## Data container for move category.
## 
## Very general categories that loosely group move effects.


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


## Returns the query Data enum i.e. Data.MOVE_CATEGORY.
func get_query() -> int:
	return Data.MOVE_CATEGORY
