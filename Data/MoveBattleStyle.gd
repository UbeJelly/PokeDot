class_name MoveBattleStyle extends Resource
## Data container for move battle style.
## 
## Styles of moves when used in the Battle Palace.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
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


func set_data(id: int = 0, _name: String = "", names: Array = []) -> void:

	data = {
		"id": id,
		"name": _name,
		"names": names
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.MOVE_BATTLE_STYLE.
func get_query() -> int:
	return Data.MOVE_BATTLE_STYLE
