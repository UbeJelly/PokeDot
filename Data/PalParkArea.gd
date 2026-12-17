class_name PalParkArea extends Resource
## Data container for pal park area.
## 
## Areas used for grouping Pokémon encounters in Pal Park. They’re like habitats that are specific to Pal Park.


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
	"pokemon_encounters": [
		{
			"base_score": 0,
			"rate": 0,
			"pokemon_species": {
				"name": "",
				"url": ""
			}
		}
	]
}


func set_data(id: int = 0, _name: String = "", names: Array = [], pokemon_encounters: Array = []) -> void:

	data = {
		"id": id,
		"name": _name,
		"names": names,
		"pokemon_encounters": pokemon_encounters
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.PAL_PARK_AREA.
func get_query() -> int:
	return Data.PAL_PARK_AREA
