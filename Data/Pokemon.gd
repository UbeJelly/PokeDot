class_name Pokemon extends Resource
## Data container for Pokémon.
## 
## Pokémon are the creatures that inhabit the world of the Pokémon games. They can be caught using Pokéballs and trained by battling with other Pokémon. Each Pokémon belongs to a specific species but may take on a variant which makes it differ from other Pokémon of the same species, such as base stats, available abilities and typings.


@export var data: Dictionary = {
	"id": 0,
	"name": "",
	"base_experience": 0,
	"height": 0,
	"is_default": true,
	"order": 0,
	"weight": 0,
	"abilities": [
		{
			"is_hidden": true,
			"slot": 0,
			"ability": {
				"name": "",
				"url": ""
			}
		}
	],
	"forms": [
		{
			"name": "",
			"url": ""
		}
	],
	"game_indices": [
		{
			"game_index": 0,
			"version": {
				"name": "",
				"url": ""
			}
		}
	],
	"held_items": [
		{
			"item": {
				"name": "",
				"url": ""
			},
			"version_details": [
				{
					"rarity": 0,
					"version": {
						"name": "",
						"url": ""
					}
				}
			]
		}
	],
	"location_area_encounters": "",
	"moves": [
		{
			"move": {
				"name": "",
				"url": ""
			},
			"version_group_details": [
				{
					"level_learned_at": 0,
					"version_group": {
						"name": "",
						"url": ""
					},
					"move_learn_method": {
						"name": "",
						"url": ""
					},
					"order": 0
				}
			]
		}
	],
	"species": {
		"name": "",
		"url": ""
	},
	"sprites": {
		"back_default": "",
		"back_female": null,
		"back_shiny": "",
		"back_shiny_female": null,
		"front_default": "",
		"front_female": null,
		"front_shiny": "",
		"front_shiny_female": null,
		"other": {
			"dream_world": {
				"front_default": "",
				"front_female": null
			},
			"home": {
				"front_default": "",
				"front_female": null,
				"front_shiny": "",
				"front_shiny_female": null
			},
			"official-artwork": {
				"front_default": "",
				"front_shiny": ""
			},
			"showdown": {
				"back_default": "",
				"back_female": null,
				"back_shiny": "",
				"back_shiny_female": null,
				"front_default": "",
				"front_female": null,
				"front_shiny": "",
				"front_shiny_female": null
			}
		},
		"versions": {
			"generation-i": {
				"red-blue": {
					"back_default": "",
					"back_gray": "",
					"front_default": "",
					"front_gray": ""
				},
				"yellow": {
					"back_default": "",
					"back_gray": "",
					"front_default": "",
					"front_gray": ""
				}
			},
			"generation-ii": {
				"crystal": {
					"back_default": "",
					"back_shiny": "",
					"front_default": "",
					"front_shiny": ""
				},
				"gold": {
					"back_default": "",
					"back_shiny": "",
					"front_default": "",
					"front_shiny": ""
				},
				"silver": {
					"back_default": "",
					"back_shiny": "",
					"front_default": "",
					"front_shiny": ""
				}
			},
			"generation-iii": {
				"emerald": {
					"front_default": "",
					"front_shiny": ""
				},
				"firered-leafgreen": {
					"back_default": "",
					"back_shiny": "",
					"front_default": "",
					"front_shiny": ""
				},
				"ruby-sapphire": {
					"back_default": "",
					"back_shiny": "",
					"front_default": "",
					"front_shiny": ""
				}
			},
			"generation-iv": {
				"diamond-pearl": {
					"back_default": "",
					"back_female": null,
					"back_shiny": "",
					"back_shiny_female": null,
					"front_default": "",
					"front_female": null,
					"front_shiny": "",
					"front_shiny_female": null
				},
				"heartgold-soulsilver": {
					"back_default": "",
					"back_female": null,
					"back_shiny": "",
					"back_shiny_female": null,
					"front_default": "",
					"front_female": null,
					"front_shiny": "",
					"front_shiny_female": null
				},
				"platinum": {
					"back_default": "",
					"back_female": null,
					"back_shiny": "",
					"back_shiny_female": null,
					"front_default": "",
					"front_female": null,
					"front_shiny": "",
					"front_shiny_female": null
				}
			},
			"generation-v": {
				"black-white": {
					"animated": {
						"back_default": "",
						"back_female": null,
						"back_shiny": "",
						"back_shiny_female": null,
						"front_default": "",
						"front_female": null,
						"front_shiny": "",
						"front_shiny_female": null
					},
					"back_default": "",
					"back_female": null,
					"back_shiny": "",
					"back_shiny_female": null,
					"front_default": "",
					"front_female": null,
					"front_shiny": "",
					"front_shiny_female": null
				}
			},
			"generation-vi": {
				"omegaruby-alphasapphire": {
					"front_default": "",
					"front_female": null,
					"front_shiny": "",
					"front_shiny_female": null
				},
				"x-y": {
					"front_default": "",
					"front_female": null,
					"front_shiny": "",
					"front_shiny_female": null
				}
			},
			"generation-vii": {
				"icons": {
					"front_default": "",
					"front_female": null
				},
				"ultra-sun-ultra-moon": {
					"front_default": "",
					"front_female": null,
					"front_shiny": "",
					"front_shiny_female": null
				}
			},
			"generation-viii": {
				"icons": {
					"front_default": "",
					"front_female": null
				}
			}
		}
	},
	"cries": {
		"latest": "",
		"legacy": ""
	},
	"stats": [
		{
			"base_stat": 0,
			"effort": 0,
			"stat": {
				"name": "",
				"url": ""
			}
		}
	],
	"types": [
		{
			"slot": 0,
			"type": {
				"name": "",
				"url": ""
			}
		}
	],
	"past_types": [
		{
			"generation": {
				"name": "",
				"url": ""
			},
			"types": [
				{
					"slot": 0,
					"type": {
						"name": "",
						"url": ""
					}
				}
			]
		}
	],
	"past_abilities": [
		{
			"generation": {
				"name": "",
				"url": ""
			},
			"abilities": [
				{
					"ability": null,
					"is_hidden": true,
					"slot": 0
				}
			]
		}
	]
}


func set_data(id: int = 0, _name: String = "", base_experience: int = 0, height: int = 0, is_default: bool = true, order: int = 0, weight: int = 0, abilities: Array = [], forms: Array = [], game_indices: Array = [], held_items: Array = [], location_area_encounters: String = "", moves: Array = [], species: Dictionary = {}, sprites: Dictionary = {}, cries: Dictionary = {}, stats: Array = [], types: Array = [], past_types: Array = [], past_abilities: Array = []) -> void:

	data = {
		"id": id,
		"name": _name,
		"base_experience": base_experience,
		"height": height,
		"is_default": is_default,
		"order": order,
		"weight": weight,
		"abilities": abilities,
		"forms": forms,
		"game_indices": game_indices,
		"held_items": held_items,
		"location_area_encounters": location_area_encounters,
		"moves": moves,
		"species": species,
		"sprites": sprites,
		"cries": cries,
		"stats": stats,
		"types": types,
		"past_types": past_types,
		"past_abilities": past_abilities
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.POKEMON.
func get_query() -> int:
	return Data.POKEMON
