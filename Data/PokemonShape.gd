class_name PokemonShape extends Resource
## Data container for Pokémon shape.
## 
## Shapes used for sorting Pokémon in a Pokédex.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"awesome_names": [
		{
			"awesome_name": "",
			"language": {
				"name": "",
				"url": ""
			}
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
	"pokemon_species": [
		{
			"name": "",
			"url": ""
		}
	]
}


func set_data(id: int = 0, _name: String = "", awesome_names: Array = [], names: Array = [], pokemon_species: Array = []) -> void:

	data = {
		"id": id,
		"name": _name,
		"awesome_names": awesome_names,
		"names": names,
		"pokemon_species": pokemon_species
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.POKEMON_SHAPE.
func get_query() -> int:
	return Data.POKEMON_SHAPE
