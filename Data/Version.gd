class_name Version extends Resource
## Data container for version.
## 
## Versions of the games, e.g., Red, Blue or Yellow.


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
	],
	"version_group": {
		"name": "",
		"url": ""
	}
}


func set_data(id: int = 0, _name: String = "", names: Array = [], version_group: Dictionary = {}) -> void:

	data = {
		"id": id,
		"name": _name,
		"names": names,
		"version_group": version_group
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.VERSION.
func get_query() -> int:
	return Data.VERSION
