class_name ItemAttribute extends Resource
## Data container for item attribute.
## 
## Item attributes define particular aspects of items, e.g.“usable in battle” or “consumable”.


@export var data: Dictionary = {
	"descriptions": [
		{
			"description": "",
			"language": {
				"name": "",
				"url": ""
			}
		}
	],
	"id": 0,
	"items": [
		{
			"name": "",
			"url": ""
		}
	],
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


func set_data(descriptions: Array = [], id: int = 0, items: Array = [], _name: String = "", names: Array = []) -> void:
	data = {
		"descriptions": descriptions,
		"id": id,
		"items": items,
		"name": _name,
		"names": names
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.ITEM_ATTRIBUTE.
func get_query() -> int:
	return Data.ITEM_ATTRIBUTE
