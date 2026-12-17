class_name MoveAilment extends Resource
## Data container for move ailment.
## 
## Move Ailments are status conditions caused by moves used during battle.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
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


func set_data(id: int = 0, _name: String = "", moves: Array = [], names: Array = []) -> void:

	data = {
		"id": id,
		"name": _name,
		"moves": moves,
		"names": names
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.MOVE_AILMENT.
func get_query() -> int:
	return Data.MOVE_AILMENT
