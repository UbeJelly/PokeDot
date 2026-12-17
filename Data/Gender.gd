class_name Gender extends Resource
## Data container for gender.
## 
## Genders were introduced in Generation II for the purposes of breeding Pokémon but can also result in visual differences or even different evolutionary lines.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"pokemon_species_details": [
		{
			"rate": 0,
			"pokemon_species": {
				"name": "",
				"url": ""
			}
		}
	],
	"required_for_evolution": [
		{
			"name": "",
			"url": ""
		}
	]
}


func set_data(id: int = 0, _name: String = "", pokemon_species_details: Array = [], required_for_evolution: Array = []) -> void:
	data = {
		"id": id,
		"name": _name,
		"pokemon_species_details": pokemon_species_details,
		"required_for_evolution": required_for_evolution
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.GENDER.
func get_query() -> int:
	return Data.GENDER
