class_name EncounterMethod extends Resource
## Data container for encounter method.
## 
## Methods by which the player might can encounter Pokémon in the wild, e.g., walking in tall grass.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"order": 0,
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


func set_data(id: int = 0, _name: String = "", order: int = 0, names: Array = []) -> void:
	data = {
		"id": id,
		"name": _name,
		"order": order,
		"names": names
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.ENCOUNTER_METHOD.
func get_query() -> int:
	return Data.ENCOUNTER_METHOD
