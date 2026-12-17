class_name ItemCategory extends Resource
## Data container for item category.
## 
## Item categories determine where items will be placed in the players bag.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"items": [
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
	],
	"pocket": {
		"name": "",
		"url": ""
	}
}


func set_data(id: int = 0, _name: String = "", items: Array = [], names: Array = [], pocket: Dictionary = {}) -> void:
	data = {
		"id": id,
		"name": _name,
		"items": items,
		"names": names,
		"pocket": pocket
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.ITEM_CATEGORY.
func get_query() -> int:
	return Data.ITEM_CATEGORY
