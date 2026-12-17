class_name PokemonColor extends Resource
## Data container for Pokémon color.
## 
## Colors used for sorting Pokémon in a Pokédex. The color listed in the Pokédex is usually the color most apparent or covering each Pokémon’s body. No orange category exists; Pokémon that are primarily orange are listed as red or brown.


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


## Returns the query Data enum i.e. Data.POKEMON_COLOR.
func get_query() -> int:
	return Data.POKEMON_COLOR
