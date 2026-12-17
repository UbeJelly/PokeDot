class_name PokemonHabitat extends Resource
## Data container for Pokémon habitat.
## 
## Habitats are generally different terrain Pokémon can be found in but can also be areas designated for rare or legendary Pokémon.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"names": [
		{
			"name": "grottes",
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


func set_data(id: int = 0, _name: String = "", names: Array = [], pokemon_species: Array = []) -> void:

	data = {
		"id": id,
		"name": _name,
		"names": names,
		"pokemon_species": pokemon_species
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.POKEMON_HABITAT.
func get_query() -> int:
	return Data.POKEMON_HABITAT
