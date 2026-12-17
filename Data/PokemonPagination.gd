class_name PokemonPagination extends Resource
## Data container for a query pagination.
## 
## Calling a resource endpoint without a resource ID or name will return a paginated list of available resources for that API. By default, a list “page” will contain up to 20 resources.


@export var data: Dictionary = {
	"count": 0,
	"next": "",
	"previous": null,
	"results": [],
}


func set_data(count: int = 0, next: String = "", previous = null, results: Array = []) -> void:
	data = {
		"count": count,
		"next": next,
		"previous": previous,
		"results": results,
	}


func get_data() -> Dictionary:
	return data


## Returns the query Data enum i.e. Data.POKEMON_PAGINATION.
func get_query() -> int:
	return Data.POKEMON_PAGINATION
