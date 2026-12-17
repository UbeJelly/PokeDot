class_name GrowthRate extends Resource
## Data container for growth rate.
## 
## Growth rates are the speed with which Pokémon gain levels through experience.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"formula": "",
	"descriptions": [
		{
			"description": "",
			"language": {
				"name": "",
				"url": ""
			}
		}
	],
	"levels": [
		{
			"level": 0,
			"experience": 0
		}
	],
	"pokemon_species": [
		{
			"name": "",
			"url": ""
		}
	]
}


func set_data(id: int = 0, _name: String = "", formula: String = "", descriptions: Array = [], levels: Array = [], pokemon_species: Array = []) -> void:
	data = {
		"id": id,
		"name": _name,
		"formula": formula,
		"descriptions": descriptions,
		"levels": levels,
		"pokemon_species": pokemon_species
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.GROWTH_RATE.
func get_query() -> int:
	return Data.GROWTH_RATE
