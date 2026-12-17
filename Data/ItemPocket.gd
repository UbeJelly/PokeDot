class_name ItemPocket extends Resource
## Data container for item pocket.
## 
## Pockets within the players bag used for storing items by category.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"categories": [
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


func set_data(id: int = 0, _name: String = "", categories: Array = [], names: Array = []) -> void:
	data = {
		"id": id,
		"name": _name,
		"categories": categories,
		"names": names
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.ITEM_POCKET.
func get_query() -> int:
	return Data.ITEM_POCKET
