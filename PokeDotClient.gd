extends HTTPRequest
class_name PokeDotClient
## The main client for pokeapi v2 that has methods for its various endpoints.
##
## Queried data are saved to any data container e.g. [Pokemon], [Ability], [Version], etc. which are [Resource] objects.
##
## You can directly load cached data from previous queries via [method PokeDotClient.load_cache].


#region Variables
const NAME_ID_ERROR := "ERROR: %s, <name_or_id> must be an int or String type."

## INFO: Toggle the visibility of callback status or requested data on terminal.
@export_group("Console Texts")
@export var print_stat := true			## Show or hide the status of functions.
@export var print_data := true			## Show or hide the requested data.
@export var print_result := true		## Show or hide the result of requests.
@export var print_response := true		## Show or hide the response of requests.
@export var print_headers := false		## Show or hide the headers of requests.

@export_group("Request Endpoint")
@export var url := "https://pokeapi.co/api/v2/"
@export var query: int = Data.POKEMON_PAGINATION

@export_group("Auto Caching")
@export var cache_path: String = OS.get_user_data_dir() + "/cache" ## The cached resources path. Example: %AppData%/Roaming/PokeDot/cache
@export var allow_caches := true ## Enable or disable caching resources.

var previous_endpoint := "" ## The previously requested endpoint.

#region Data containers
@onready var pokemon_pagination := PokemonPagination.new()
@onready var ability := Ability.new()
@onready var berry := Berry.new()
@onready var berry_flavor := BerryFlavor.new()
@onready var berry_firmness := BerryFirmness.new()
@onready var characteristic := Characteristic.new()
@onready var contest_effect := ContestEffect.new()
@onready var contest_type := ContestType.new()
@onready var egg_group := EggGroup.new()
@onready var encounter_condition := EncounterCondition.new()
@onready var encounter_condition_value := EncounterConditionValue.new()
@onready var encounter_method := EncounterMethod.new()
@onready var evolution_chain := EvolutionChain.new()
@onready var evolution_trigger := EvolutionTrigger.new()
@onready var gender := Gender.new()
@onready var generation := Generation.new()
@onready var growth_rate := GrowthRate.new()
@onready var item := Item.new()
@onready var item_attribute := ItemAttribute.new()
@onready var item_category := ItemCategory.new()
@onready var item_fling_effect := ItemFlingEffect.new()
@onready var item_pocket := ItemPocket.new()
@onready var language := Language.new()
@onready var location := Location.new()
@onready var location_area := LocationArea.new()
@onready var machine := Machine.new()
@onready var move := Move.new()
@onready var move_ailment := MoveAilment.new()
@onready var move_battle_style := MoveBattleStyle.new()
@onready var move_category := MoveCategory.new()
@onready var move_damage_class := MoveDamageClass.new()
@onready var move_learn_method := MoveLearnMethod.new()
@onready var move_target := MoveTarget.new()
@onready var nature := Nature.new()
@onready var pal_park_area := PalParkArea.new()
@onready var pokeathlon_stat := PokeAthlonStat.new()
@onready var pokedex := Pokedex.new()
@onready var pokemon := Pokemon.new()
@onready var pokemon_color := PokemonColor.new()
@onready var pokemon_form := PokemonForm.new()
@onready var pokemon_habitat := PokemonHabitat.new()
@onready var pokemon_shape := PokemonShape.new()
@onready var pokemon_species := PokemonSpecies.new()
@onready var region := Region.new()
@onready var stat := Stat.new()
@onready var super_contest_effect := SuperContestEffect.new()
@onready var type := Type.new()
@onready var version := Version.new()
@onready var version_group := VersionGroup.new()
#endregion
#endregion


func _ready() -> void:
	_init_directory(cache_path)


## Main client that starts [param HTTPRequest] for any data. Returns a request error.
## [param main_url] is the main URL. Currently uses PokeAPI v2.
## [param endpoint] is the API endpoint to request data from.
## [param method] is the name of the method, e.g. 'get_ability', to return their request status.
func PokeDotClient(main_url: String, endpoint: String, method: String) -> void:
	previous_endpoint = main_url + endpoint
	print("Request endpoint: %s\n" % previous_endpoint)

	if not main_url == "" or not endpoint == "":
		# Check first if cached, if not proceed to HTTP request.
		var cache: Resource = load_cache(previous_endpoint)
		if not cache == null:
			var data: Dictionary = cache.get_data()
			query = cache.get_query()
			set_data(data)

		else:
			var error: Error = request(previous_endpoint, ["Accept: application/json"], HTTPClient.METHOD_GET)
			if error == OK: print_rich("[color=green]✓[/color] %s() [color=green]run successfully[/color]." % method)
			else: print_rich("[color=red]❌[/color] %s() [color=red]failed[/color]." % method)
	else:
		print_rich("[color=red]❌[/color] PokeDotClient() [color=red]failed[/color]. The main_url or endpoint cannot be empty.")

#region API Calls
## Retrieves a list of Pokemons on a page and its position and stores it to PokemonPagination.
## [param endpoint] is the API endpoint to request data from. "pokemon" by default
## [param limit] is the number of Pokemons in a page. 20 items by default
## [param offset] is used to move between pages. 0 by default
func get_pokemon_pagination(endpoint: String = "pokemon", limit: int = 20, offset: int = 0) -> void:
	query = Data.POKEMON_PAGINATION
	PokeDotClient(url, "%s/?limit=%s&offset=%s" % [endpoint, limit, offset], "get_pokemon_pagination")


## Retrieves an ability data and stores it to Ability.
## [param name_or_id] is the name or id of an ability.
func get_ability(name_or_id) -> void:
	query = Data.ABILITY
	PokeDotClient(url, "ability/%s/" % str(name_or_id), "get_ability")


## Retrieves a berry data and stores it to Berry.
## [param name_or_id] is the name or id of a berry.
func get_berry(name_or_id) -> void:
	query = Data.BERRY
	PokeDotClient(url, "berry/%s/" % str(name_or_id), "get_berry")


## Retrieves a berry flavor data and stores it to BerryFlavor.
## [param name_or_id] is the name or id of a berry flavor.
func get_berry_flavor(name_or_id) -> void:
	query = Data.BERRY_FLAVOR
	PokeDotClient(url, "berry-flavor/%s/" % str(name_or_id), "get_berry_flavor")


## Retrieves a berry firmness data and stores it to BerryFirmness.
## [param name_or_id] is the name or id of a berry firmness.
func get_berry_firmness(name_or_id) -> void:
	query = Data.BERRY_FIRMNESS
	PokeDotClient(url, "berry-firmness/%s/" % str(name_or_id), "get_berry_firmness")


## Retrieves the Pokemon's highest stat and stores it to Characteristic.
## [param id] is the id of a characteristic.
func get_characteristic(id: int = 0) -> void:
	query = Data.CHARACTERISTIC
	PokeDotClient(url, "characteristic/%s/" % str(id), "get_characteristic")


## Retrieves the Pokemon moves' effects in contests and stores them to ContestEffect.
## [param id] is the id of a contest effect.
func get_contest_effect(id: int = 0) -> void:
	query = Data.CONTEST_EFFECT
	PokeDotClient(url, "contest-effect/%s/" % str(id), "get_contest_effect")


## Retrieves the categories that judges use to weigh a Pokemon's condition in contests, and stores them to ContestType.
## [param name_or_id] is the name or id of a contest type.
func get_contest_type(name_or_id) -> void:
	query = Data.CONTEST_TYPE
	PokeDotClient(url, "contest-type/%s/" % str(name_or_id), "get_contest_type")


## Retrieves the categories that determine which Pokemon are able to interbreed, and stores them to EggGroup.
## [param name_or_id] is the name or id of an egg group.
func get_egg_group(name_or_id) -> void:
	query = Data.EGG_GROUP
	PokeDotClient(url, "egg-group/%s/" % str(name_or_id), "get_egg_group")


## Retrieves the conditions that affect which Pokemon might appear in the wild, e.g., day or night, and stores them to EncounterCondition.
## [param name_or_id] is the name or id of an encounter condition.
func get_encounter_condition(name_or_id) -> void:
	query = Data.ENCOUNTER_CONDITION
	PokeDotClient(url, "encounter-condition/%s/" % str(name_or_id), "get_encounter_condition")


## Retrieves the various states that an encounter condition can have, e.g., time of day can be either day or night, and stores them to EncounterConditionValue.
## [param name_or_id] is the name or id of an encounter condition value.
func get_encounter_condition_value(name_or_id) -> void:
	query = Data.ENCOUNTER_CONDITION_VALUE
	PokeDotClient(url, "encounter-condition-value/%s/" % str(name_or_id), "get_encounter_condition_value")


## Retrieves the methods by which the player might can encounter Pokemon in the wild, e.g., walking in tall grass, and stores them to EncounterMethod.
## [param name_or_id] is the name or id of an encounter method.
func get_encounter_method(name_or_id) -> void:
	query = Data.ENCOUNTER_METHOD
	PokeDotClient(url, "encounter-method/%s/" % str(name_or_id), "get_encounter_method")


## Retrieves the Pokemon's family tree and stores it to EvolutionChain.
## [param id] is the id of an evolution chain.
func get_evolution_chain(id: int = 0) -> void:
	query = Data.EVOLUTION_CHAIN
	PokeDotClient(url, "evolution-chain/%s/" % str(id), "get_evolution_chain")


## Retrieves the events and conditions that cause a Pokemon to evolve and stores them to EvolutionTrigger.
## [param name_or_id] is the name or id of an evolution trigger.
func get_evolution_trigger(name_or_id) -> void:
	query = Data.EVOLUTION_TRIGGER
	PokeDotClient(url, "evolution-trigger/%s/" % str(name_or_id), "get_evolution_trigger")


## Retrieves the details about gender i.e. species, rate, and evolution requirements, and stores them to Gender.
## [param name_or_id] is the name or id of a gender.
func get_gender(name_or_id) -> void:
	query = Data.GENDER
	PokeDotClient(url, "gender/%s/" % str(name_or_id), "get_gender")


## Retrieves the details about a grouping of the Pokemon games that are separated based on the Pokemon they include and stores them to Generation.
## [param name_or_id] is the name or id of a generation.
func get_generation(name_or_id) -> void:
	query = Data.GENERATION
	PokeDotClient(url, "generation/%s/" % str(name_or_id), "get_generation")


## Retrieves the speed in which a Pokemon gain levels through experience and stores it to GrowthRate.
## [param name_or_id] is the name or id of growth rate.
func get_growth_rate(name_or_id) -> void:
	query = Data.GROWTH_RATE
	PokeDotClient(url, "growth-rate/%s/" % str(name_or_id), "get_growth_rate")


## Retrieves an object in the games which the player can pick up, keep in their bag, and use in some manner, and stores it to Item.
## [param name_or_id] is the name or id of an item.
func get_item(name_or_id) -> void:
	query = Data.ITEM
	PokeDotClient(url, "item/%s/" % str(name_or_id), "get_item")


## Retrieves the definition of particular aspects of items, e.g. "usable in battle" or "consumable", and stores it to ItemAttribute.
## [param name_or_id] is the name or id of an item attribute.
func get_item_attribute(name_or_id) -> void:
	query = Data.ITEM_ATTRIBUTE
	PokeDotClient(url, "item-attribute/%s/" % str(name_or_id), "get_item_attribute")


## Retrieves the category that determine where items will be placed in the players bag, and stores it to ItemCategory.
## [param name_or_id] is the name or id of an item category.
func get_item_category(name_or_id) -> void:
	query = Data.ITEM_CATEGORY
	PokeDotClient(url, "item-category/%s/" % str(name_or_id), "get_item_category")


## Retrieves the various effects of the move "Fling" when used with different items, and stores them to ItemFlingEffect.
## [param name_or_id] is the name or id of an item fling effect.
func get_item_fling_effect(name_or_id) -> void:
	query = Data.ITEM_FLING_EFFECT
	PokeDotClient(url, "item-fling-effect/%s/" % str(name_or_id), "get_item_fling_effect")


## Retrieves the bag pocket used for storing items by category and stores it ItemPocket.
## [param name_or_id] is the name or id of an item pocket.
func get_item_pocket(name_or_id) -> void:
	query = Data.ITEM_POCKET
	PokeDotClient(url, "item-pocket/%s/" % str(name_or_id), "get_item_pocket")


## Retrieves the languages for translations of API resource information, and stores them to Language.
## [param name_or_id] is the name or id of a language.
func get_language(name_or_id) -> void:
	query = Data.LANGUAGE
	PokeDotClient(url, "language/%s/" % str(name_or_id), "get_language")


## Retrieves the locations that can be visited within the games and stores them to Location.
## [param name_or_id] is the name or id of a location.
func get_location(name_or_id) -> void:
	query = Data.LOCATION
	PokeDotClient(url, "location/%s/" % str(name_or_id), "get_location")


## Retrieves the sections of areas, such as floors in a building or cave, and stores them to LocationArea.
## [param name_or_id] is the name or id of a location area.
func get_location_area(name_or_id) -> void:
	query = Data.LOCATION_AREA
	PokeDotClient(url, "location-area/%s/" % str(name_or_id), "get_location_area")


## Retrieves the items that teach moves to Pokemon and stores them to Machine.
## [param id] is the id of a machine.
func get_machine(id: int = 0) -> void:
	query = Data.MACHINE
	PokeDotClient(url, "machine/%s/" % str(id), "get_machine")


## Retrieves the skills of Pokemon in battle and stores them to Move.
## [param name_or_id] is the name or id of a move.
func get_move(name_or_id) -> void:
	query = Data.MOVE
	PokeDotClient(url, "move/%s/" % str(name_or_id), "get_move")


## Retrieves the status conditions which are caused by moves used during battle, and stores them to MoveAilment.
## [param name_or_id] is the name or id of a move ailment.
func get_move_ailment(name_or_id) -> void:
	query = Data.MOVE_AILMENT
	PokeDotClient(url, "move-ailment/%s/" % str(name_or_id), "get_move_ailment")


## Retrieves the styles of moves when used in the Battle Palace and stores them to MoveBattleStyle.
## [param name_or_id] is the name or id of a move battle style.
func get_move_battle_style(name_or_id) -> void:
	query = Data.MOVE_BATTLE_STYLE
	PokeDotClient(url, "move-battle-style/%s/" % str(name_or_id), "get_move_battle_style")


## Retrieves the very general categories that loosely group move effects and stores them to MoveCategory.
## [param name_or_id] is the name or id of a move category.
func get_move_category(name_or_id) -> void:
	query = Data.MOVE_CATEGORY
	PokeDotClient(url, "move-category/%s/" % str(name_or_id), "get_move_category")


## Retrieves the damage classes moves can have, e.g. physical, special, or non-damaging, and stores them to MoveDamageClass.
## [param name_or_id] is the name or id of a move damage class.
func get_move_damage_class(name_or_id) -> void:
	query = Data.MOVE_DAMAGE_CLASS
	PokeDotClient(url, "move-damage-class/%s/" % str(name_or_id), "get_move_damage_class")


## Retrieves the methods by which Pokemon can learn moves and stores them to MoveLearnMethod.
## [param name_or_id] is the name or id of a move learn method.
func get_move_learn_method(name_or_id) -> void:
	query = Data.MOVE_LEARN_METHOD
	PokeDotClient(url, "move-learn-method/%s/" % str(name_or_id), "get_move_learn_method")


## Retrieves the targets which moves can be directed at during battle, and stores them to MoveTarget.
## [param name_or_id] is the name or id of a move target.
func get_move_target(name_or_id) -> void:
	query = Data.MOVE_TARGET
	PokeDotClient(url, "move-target/%s/" % str(name_or_id), "get_move_target")


## Retrieves the influence on how a Pokemon's stats grow, and stores it to Nature.
## [param name_or_id] is the name or id of a nature.
func get_nature(name_or_id) -> void:
	query = Data.NATURE
	PokeDotClient(url, "nature/%s/" % str(name_or_id), "get_nature")


## Retrieves the areas used for grouping Pokemon encounters in Pal Park, and stores them to PalParkArea.
## [param name_or_id] is the name or id of a Pal Park area.
func get_pal_park_area(name_or_id) -> void:
	query = Data.PAL_PARK_AREA
	PokeDotClient(url, "pal-park-area/%s/" % str(name_or_id), "get_pal_park_area")


## Retrieves the different attributes of a Pokemon's performance in Pokeathlons, and stores them to PokeAthlonStat.
func get_pokeathlon_stat(name_or_id) -> void:
	query = Data.POKEATHLON_STAT
	PokeDotClient(url, "pokeathlon-stat/%s/" % str(name_or_id), "get_pokeathlon_stat")


## Retrieves a handheld electronic Pokemon encyclopedia device, and stores it to Pokedex.
## [param name_or_id] is the name or id of a Pokedex.
func get_pokedex(name_or_id) -> void:
	query = Data.POKEDEX
	PokeDotClient(url, "pokedex/%s/" % str(name_or_id), "get_pokedex")


## Retrieves the creatures that inhabit the world of the Pokemon games, and stores them to Pokemon.
## [param name_or_id] is the name or id of a Pokemon.
func get_pokemon(name_or_id) -> void:
	query = Data.POKEMON
	PokeDotClient(url, "pokemon/%s/" % str(name_or_id), "get_pokemon")


## Retrieves the colors used for sorting Pokemon in a Pokedex, and stores them to PokemonColor.
func get_pokemon_color(name_or_id) -> void:
	query = Data.POKEMON_COLOR
	PokeDotClient(url, "pokemon-color/%s/" % str(name_or_id), "get_pokemon_color")


## Retrieves some visually different forms of a Pokemon, and stores them to PokemonForm.
## [param name_or_id] is the name or id of a Pokemon form.
func get_pokemon_form(name_or_id) -> void:
	query = Data.POKEMON_FORM
	PokeDotClient(url, "pokemon-form/%s/" % str(name_or_id), "get_pokemon_form")


## Retrieves the different terrain where Pokemon can be found in, and stores them to PokemonHabitat.
## [param name_or_id] is the name or id of a Pokemon habitat.
func get_pokemon_habitat(name_or_id) -> void:
	query = Data.POKEMON_HABITAT
	PokeDotClient(url, "pokemon-habitat/%s/" % str(name_or_id), "get_pokemon_habitat")


## Retrieves the shapes used for sorting Pokemon in a Pokedex, and stores them to PokemonShape.
## [param name_or_id] is the name or id of a Pokemon shape.
func get_pokemon_shape(name_or_id) -> void:
	query = Data.POKEMON_SHAPE
	PokeDotClient(url, "pokemon-shape/%s/" % str(name_or_id), "get_pokemon_shape")


## Retrieves the basis for at least one Pokemon and stores it to PokemonSpecies.
## [param name_or_id] is the name or id of Pokemon species.
func get_pokemon_species(name_or_id) -> void:
	query = Data.POKEMON_SPECIES
	PokeDotClient(url, "pokemon-species/%s/" % str(name_or_id), "get_pokemon_species")


## Retrieves an organized area of the Pokemon world and stores it to Region.
## [param name_or_id] is the name or id of a region.
func get_region(name_or_id) -> void:
	query = Data.REGION
	PokeDotClient(url, "region/%s/" % str(name_or_id), "get_region")


## Retrieves what determines certain aspects of battles and stores them to Stat.
func get_stat(name_or_id) -> void:
	query = Data.STAT
	PokeDotClient(url, "stat/%s/" % str(name_or_id), "get_stat")


## Retrieves the effects of moves when used in super contests, and stores them to SuperContestEffect.
## [param name_or_id] is the name or id of a super contest effect.
func get_super_contest_effect(name_or_id) -> void:
	query = Data.SUPER_CONTEST_EFFECT
	PokeDotClient(url, "super-contest-effect/%s/" % str(name_or_id), "get_super_contest_effect")


## Retrieves the properties for Pokemon and their moves and stores them to Type.
## [param name_or_id] is the name or id of a Pokemon type.
func get_type(name_or_id) -> void:
	query = Data.TYPE
	PokeDotClient(url, "type/%s/" % str(name_or_id), "get_type")


## Retrieves the versions of the games, e.g., Red, Blue or Yellow, and stores them to Version.
## [param name_or_id] is the name or id of a Pokemon version.
func get_version(name_or_id) -> void:
	query = Data.VERSION
	PokeDotClient(url, "version/%s/" % str(name_or_id), "get_version")


## Retrieves the version groups which categorize highly similar versions of the games, and stores them to VersionGroup.
## [param name_or_id] is the name or id of a Pokemon version group.
func get_version_group(name_or_id) -> void:
	query = Data.VERSION_GROUP
	PokeDotClient(url, "version-group/%s/" % str(name_or_id), "get_version_group")
#endregion


func _on_request_completed(result, response_code, headers, body) -> void:
	if print_result == true:
		
		if result == RESULT_SUCCESS:
			print_rich("[color=green]✓[/color] HTTP request result code: [color=green]RESULT_SUCCESS[/color]")
		else:
			print_rich("[color=red]❌[/color] HTTP request failed. Error: [color=red]%s[/color]" % find_key(get_native_enum_dict("HTTPRequest", "Result"), result))

	if response_code == HTTPClient.RESPONSE_OK:
		if print_response == true:
			print_rich("[color=green]✓[/color] HTTP request response code: [color=green]%s[/color]\n" % find_key(get_native_enum_dict("HTTPClient", "ResponseCode"), response_code))

		set_data(_parse_JSON(body))

	else:
		if print_response == true:
			print_rich("[color=red]❌[/color] Validation Error! HTTP request response code: [color=red]%s[/color]\n" % find_key(get_native_enum_dict("HTTPClient", "ResponseCode"), response_code))

	if print_headers == true:
		print("%s\n" % JSON.stringify(headers, "  "))


## Sets the query data to its designated query data container e.g. Ability Resource.
## [param data] the Dictionary received from an HTTPRequest or a cached Resource.
func set_data(data: Dictionary) -> void:
	match query:
		Data.POKEMON_PAGINATION:
			pokemon_pagination.set_data(
				data.get("count"),
				data.get("next"),
				data.get("previous"),
				data.get("results")
			)
			save_cache(pokemon_pagination)

		Data.ABILITY:
			ability.set_data(
				data.get("id"),
				data.get("name"),
				data.get("is_main_series"),
				data.get("generation"),
				data.get("names"),
				data.get("effect_entries"),
				data.get("effect_changes"),
				data.get("flavor_text_entries"),
				data.get("pokemon")
			)
			save_cache(ability)

		Data.BERRY:
			berry.set_data(
				data.get("id"),
				data.get("name"),
				data.get("growth_time"),
				data.get("max_harvest"),
				data.get("natural_gift_power"),
				data.get("size"),
				data.get("smoothness"),
				data.get("soil_dryness"),
				data.get("firmness"),
				data.get("flavors"),
				data.get("item"),
				data.get("natural_gift_type")
			)
			save_cache(berry)

		Data.BERRY_FLAVOR:
			berry_flavor.set_data(
				data.get("id"),
				data.get("name"),
				data.get("berries"),
				data.get("contest_type"),
				data.get("names")
			)
			save_cache(berry_flavor)

		Data.BERRY_FIRMNESS:
			berry_firmness.set_data(
				data.get("id"),
				data.get("name"),
				data.get("berries"),
				data.get("names")
			)
			save_cache(berry_firmness)

		Data.CHARACTERISTIC:
			characteristic.set_data(
				data.get("id"),
				data.get("gene_modulo"),
				data.get("possible_values"),
				data.get("highest_stat"),
				data.get("descriptions")
			)
			save_cache(characteristic)

		Data.CONTEST_EFFECT:
			contest_effect.set_data(
				data.get("id"),
				data.get("appeal"),
				data.get("jam"),
				data.get("effect_entries"),
				data.get("flavor_text_entries")
			)
			save_cache(contest_effect)

		Data.CONTEST_TYPE:
			contest_type.set_data(
				data.get("id"),
				data.get("name"),
				data.get("berry_flavor"),
				data.get("names")
			)
			save_cache(contest_type)

		Data.EGG_GROUP:
			egg_group.set_data(
				data.get("id"),
				data.get("name"),
				data.get("names"),
				data.get("pokemon_species")
			)
			save_cache(egg_group)

		Data.ENCOUNTER_CONDITION:
			encounter_condition.set_data(
				data.get("id"),
				data.get("name"),
				data.get("values"),
				data.get("names")
			)
			save_cache(encounter_condition)

		Data.ENCOUNTER_CONDITION_VALUE:
			encounter_condition_value.set_data(
				data.get("id"),
				data.get("name"),
				data.get("condition"),
				data.get("names")
			)
			save_cache(encounter_condition_value)

		Data.ENCOUNTER_METHOD:
			encounter_method.set_data(
				data.get("id"),
				data.get("name"),
				data.get("order"),
				data.get("names")
			)
			save_cache(encounter_method)

		Data.EVOLUTION_CHAIN:
			evolution_chain.set_data(
				data.get("id"),
				data.get("baby_trigger_item"),
				data.get("chain")
			)
			save_cache(evolution_chain)

		Data.EVOLUTION_TRIGGER:
			evolution_trigger.set_data(
				data.get("id"),
				data.get("name"),
				data.get("names"),
				data.get("pokemon_species")
			)
			save_cache(evolution_trigger)

		Data.GENDER:
			gender.set_data(
				data.get("id"),
				data.get("name"),
				data.get("pokemon_species_details"),
				data.get("required_for_evolution")
			)
			save_cache(gender)

		Data.GENERATION:
			generation.set_data(
				data.get("id"),
				data.get("name"),
				data.get("abilities"),
				data.get("main_region"),
				data.get("moves"),
				data.get("names"),
				data.get("pokemon_species"),
				data.get("types"),
				data.get("version_groups")
			)
			save_cache(generation)

		Data.GROWTH_RATE:
			growth_rate.set_data(
				data.get("id"),
				data.get("name"),
				data.get("formula"),
				data.get("descriptions"),
				data.get("levels"),
				data.get("pokemon_species")
			)
			save_cache(growth_rate)

		Data.ITEM:
			item.set_data(
				data.get("attributes"),
				data.get("category"),
				data.get("effect_entries"),
				data.get("flavor_text_entries"),
				data.get("game_indices"),
				data.get("names"),
				data.get("sprites"),
				data.get("held_by_pokemon"),
				data.get("baby_trigger_for")
			)
			save_cache(item)

		Data.ITEM_ATTRIBUTE:
			item_attribute.set_data(
				data.get("descriptions"),
				data.get("id"),
				data.get("items"),
				data.get("name"),
				data.get("names")
			)
			save_cache(item_attribute)

		Data.ITEM_CATEGORY:
			item_category.set_data(
				data.get("id"),
				data.get("name"),
				data.get("items"),
				data.get("names"),
				data.get("pocket")
			)
			save_cache(item_category)

		Data.ITEM_FLING_EFFECT:
			item_fling_effect.set_data(
				data.get("id"),
				data.get("name"),
				data.get("effect_entries"),
				data.get("items")
			)
			save_cache(item_fling_effect)

		Data.ITEM_POCKET:
			item_pocket.set_data(
				data.get("id"),
				data.get("name"),
				data.get("categories"),
				data.get("names")
			)
			save_cache(item_pocket)

		Data.LANGUAGE:
			language.set_data(
				data.get("id"),
				data.get("name"),
				data.get("official"),
				data.get("iso639"),
				data.get("iso3166"),
				data.get("names")
			)
			save_cache(language)

		Data.LOCATION:
			location.set_data(
				data.get("id"),
				data.get("name"),
				data.get("region"),
				data.get("names"),
				data.get("game_indices"),
				data.get("areas")
			)
			save_cache(location)

		Data.LOCATION_AREA:
			location_area.set_data(
				data.get("id"),
				data.get("name"),
				data.get("game_index"),
				data.get("encounter_method_rates"),
				data.get("location"),
				data.get("names"),
				data.get("pokemon_encounters")
			)
			save_cache(location_area)

		Data.MACHINE:
			machine.set_data(
				data.get("id"),
				data.get("item"),
				data.get("move"),
				data.get("version_group")
			)
			save_cache(machine)

		Data.MOVE:
			move.set_data(
				data.get("id"),
				data.get("name"),
				data.get("accuracy"),
				data.get("effect_chance"),
				data.get("pp"),
				data.get("priority"),
				data.get("power"),
				data.get("contest_combos"),
				data.get("contest_type"),
				data.get("contest_effect"),
				data.get("damage_class"),
				data.get("effect_entries"),
				data.get("effect_changes"),
				data.get("generation"),
				data.get("meta"),
				data.get("names"),
				data.get("past_values"),
				data.get("stat_changes"),
				data.get("super_contest_effect"),
				data.get("target"),
				data.get("type"),
				data.get("learned_by_pokemon"),
				data.get("flavor_text_entries")
			)
			save_cache(move)

		Data.MOVE_AILMENT:
			move_ailment.set_data(
				data.get("id"),
				data.get("name"),
				data.get("moves"),
				data.get("names")
			)
			save_cache(move_ailment)

		Data.MOVE_BATTLE_STYLE:
			move_battle_style.set_data(
				data.get("id"),
				data.get("name"),
				data.get("names")
			)
			save_cache(move_battle_style)

		Data.MOVE_CATEGORY:
			move_category.set_data(
				data.get("id"),
				data.get("name"),
				data.get("descriptions"),
				data.get("moves")
			)
			save_cache(move_category)

		Data.MOVE_DAMAGE_CLASS:
			move_damage_class.set_data(
				data.get("id"),
				data.get("name"),
				data.get("descriptions"),
				data.get("moves")
			)
			save_cache(move_damage_class)

		Data.MOVE_LEARN_METHOD:
			move_learn_method.set_data(
				data.get("id"),
				data.get("name"),
				data.get("names"),
				data.get("descriptions"),
				data.get("version_groups")
			)
			save_cache(move_learn_method)

		Data.MOVE_TARGET:
			move_target.set_data(
				data.get("id"),
				data.get("name"),
				data.get("descriptions"),
				data.get("moves"),
				data.get("names")
			)
			save_cache(move_target)

		Data.NATURE:
			nature.set_data(
				data.get("id"),
				data.get("name"),
				data.get("decreased_stat"),
				data.get("increased_stat"),
				data.get("likes_flavor"),
				data.get("hates_flavor"),
				data.get("pokeathlon_stat_changes"),
				data.get("move_battle_style_preferences"),
				data.get("names")
			)
			save_cache(nature)

		Data.PAL_PARK_AREA:
			pal_park_area.set_data(
				data.get("id"),
				data.get("name"),
				data.get("names"),
				data.get("pokemon_encounters")
			)
			save_cache(pal_park_area)

		Data.POKEATHLON_STAT:
			pokeathlon_stat.set_data(
				data.get("id"),
				data.get("name"),
				data.get("affecting_natures"),
				data.get("names")
			)
			save_cache(pokeathlon_stat)

		Data.POKEDEX:
			pokedex.set_data(
				data.get("id"),
				data.get("name"),
				data.get("is_main_series"),
				data.get("descriptions"),
				data.get("names"),
				data.get("pokemon_entries"),
				data.get("region"),
				data.get("version_groups")
			)
			save_cache(pokedex)

		Data.POKEMON:
			pokemon.set_data(
				data.get("id"),
				data.get("name"),
				data.get("base_experience"),
				data.get("height"),
				data.get("is_default"),
				data.get("order"),
				data.get("weight"),
				data.get("abilities"),
				data.get("forms"),
				data.get("game_indices"),
				data.get("held_items"),
				data.get("location_area_encounters"),
				data.get("moves"),
				data.get("species"),
				data.get("sprites"),
				data.get("cries"),
				data.get("stats"),
				data.get("types"),
				data.get("past_types"),
				data.get("past_abilities")
			)
			save_cache(pokemon)

		Data.POKEMON_COLOR:
			pokemon_color.set_data(
				data.get("id"),
				data.get("name"),
				data.get("names"),
				data.get("pokemon_species")
			)
			save_cache(pokemon_color)

		Data.POKEMON_FORM:
			pokemon_form.set_data(
				data.get("id"),
				data.get("name"),
				data.get("order"),
				data.get("form_order"),
				data.get("is_default"),
				data.get("is_battle_only"),
				data.get("is_mega"),
				data.get("form_name"),
				data.get("pokemon"),
				data.get("sprites"),
				data.get("types"),
				data.get("version_group")
			)
			save_cache(pokemon_form)

		Data.POKEMON_HABITAT:
			pokemon_habitat.set_data(
				data.get("id"),
				data.get("name"),
				data.get("names"),
				data.get("pokemon_species")
			)
			save_cache(pokemon_habitat)

		Data.POKEMON_SHAPE:
			pokemon_shape.set_data(
				data.get("id"),
				data.get("name"),
				data.get("awesome_names"),
				data.get("names"),
				data.get("pokemon_species")
			)
			save_cache(pokemon_shape)

		Data.POKEMON_SPECIES:
			pokemon_species.set_data(
				data.get("id"),
				data.get("name"),
				data.get("order"),
				data.get("gender_rate"),
				data.get("capture_rate"),
				data.get("base_happiness"),
				data.get("is_baby"),
				data.get("is_legendary"),
				data.get("is_mythical"),
				data.get("hatch_counter"),
				data.get("has_gender_differences"),
				data.get("forms_switchable"),
				data.get("growth_rate"),
				data.get("pokedex_numbers"),
				data.get("egg_groups"),
				data.get("color"),
				data.get("shape"),
				data.get("evolves_from_species"),
				data.get("evolution_chain"),
				data.get("habitat"),
				data.get("generation"),
				data.get("names"),
				data.get("flavor_text_entries"),
				data.get("form_descriptions"),
				data.get("genera"),
				data.get("varieties")
			)
			save_cache(pokemon_species)

		Data.REGION:
			region.set_data(
				data.get("id"),
				data.get("name"),
				data.get("locations"),
				data.get("main_generation"),
				data.get("names"),
				data.get("pokedexes"),
				data.get("version_groups")
			)
			save_cache(region)

		Data.STAT:
			stat.set_data(
				data.get("id"),
				data.get("name"),
				data.get("game_index"),
				data.get("is_battle_only"),
				data.get("affecting_moves"),
				data.get("affecting_natures"),
				data.get("characteristics"),
				data.get("move_damage_class"),
				data.get("names")
			)
			save_cache(stat)

		Data.SUPER_CONTEST_EFFECT:
			super_contest_effect.set_data(
				data.get("id"),
				data.get("appeal"),
				data.get("flavor_text_entries"),
				data.get("moves")
			)
			save_cache(super_contest_effect)

		Data.TYPE:
			type.set_data(
				data.get("id"),
				data.get("name"),
				data.get("damage_relations"),
				data.get("past_damage_relations"),
				data.get("game_indices"),
				data.get("generation"),
				data.get("move_damage_class"),
				data.get("names"),
				data.get("pokemon"),
				data.get("moves")
			)
			save_cache(type)

		Data.VERSION:
			version.set_data(
				data.get("id"),
				data.get("name"),
				data.get("names"),
				data.get("version_group")
			)
			save_cache(version)

		Data.VERSION_GROUP:
			version_group.set_data(
				data.get("id"),
				data.get("name"),
				data.get("order"),
				data.get("generation"),
				data.get("move_learn_methods"),
				data.get("pokedexes"),
				data.get("regions"),
				data.get("versions")
			)
			save_cache(version_group)


#region Save and Load Caches
## Saves data resource (e.g. Ability) to the cache path.
## [param data] is the Resource to save data from.
func save_cache(data: Resource) -> void:
	var dir = DirAccess.open(cache_path)
	if dir:
		var cache_name: String = previous_endpoint
		var cache_file: String = cache_path + "/%s.res" % cache_name.uri_encode()
		var error: Error = ResourceSaver.save(data, cache_file)
		print("Saving data Resource as cache...\n")
		if not error == OK:
			print_rich("[color=red]❌ ERROR:[/color] File cannot be saved. Error code: %s\n" % error_string(error))
		else:
			print_rich("[color=green]✓ Successfully[/color] saved data Resource as cache at [url=%s]%s[/url].\n" % [cache_file.get_base_dir(), cache_file])


## Loads data resource (e.g. Ability) from the cache path.
## [param uri] is the request uri of the cached file to load data from.
func load_cache(uri: String) -> Resource:
	var dir = DirAccess.open(cache_path)
	if dir: 
		var path: String = cache_path + "/%s.res" % uri.uri_encode()
		print("Loading cache as data Resource...\n")
		if dir.file_exists(path):
			print_rich("[color=green]✓ Successfully[/color] loaded cache as data Resource from [url=%s]%s[/url].\n" % [path.get_base_dir(), path])
			return ResourceLoader.load(path, "Resource")
		else:
			print_rich("[color=red]❌ ERROR:[/color] File at %s doesn't exist.\n" % path)
			print("Proceeding to HTTPRequest instead...\n")
			return null
	print_rich("[color=red]❌ ERROR:[/color] Not a valid directory. File %s not found.\n" % uri)
	return null


## Initializes the directory. It creates the directory if it doesn't exist at path.
## [param path] is the directory path to save and load files from.
func _init_directory(path := "") -> void:
	if not DirAccess.dir_exists_absolute(path):
		var error: Error = DirAccess.make_dir_absolute(path)
		if not error == OK:
			print_rich("[color=red]❌ ERROR:[/color] Making directory at %s failed. Error code: " % path, error_string(error))
		else:
			print_rich("[color=green]✓ Successfully[/color] created directory at %s.")
#endregion


## Parses JSON and returns as Dictionary.
## [param body] is the received object from a completed request.
func _parse_JSON(body: PackedByteArray) -> Dictionary:
	var json := JSON.new()
	var string: String = body.get_string_from_utf8()
	var error: int = json.parse(string)

	if error == OK:
		var data_got: Variant = json.data
		if typeof(data_got) == TYPE_DICTIONARY:
			if print_data == true:
				print(JSON.stringify(data_got, "\t")+"\n")
			return data_got
		else:
			if print_data == true:
				print("❌ _parse_JSON() failed. Unexpected data.")
			return {}
	else:
		if print_data == true:
			print("❌ _parse_JSON() error: ", json.get_error_message(), " in ", string, " at line ", json.get_error_line(), ".")
		return {}


## Get the key String from a Dictionary.
## [param dictionary] Is the Dictionary to get keys from.
## [param value] Is the value of the key in this Dictionary.
func find_key(dictionary: Dictionary, value: int) -> String:
	for key in dictionary.keys():
		if dictionary.get(key) == value:
			return key
	return ""


## Get the enum from a native class as Dictionary.
## [param cls] Is the native class where to get the enum from.
## [param enum_name] Is the name of the enum from this native class.
func get_native_enum_dict(cls: StringName, enum_name: StringName) -> Dictionary:
	var result = {}
	if not ClassDB.class_has_enum(cls, enum_name):
		print("Class %s does not have %s" % [cls, enum_name])
		return result
	var keys = ClassDB.class_get_enum_constants(cls, enum_name)
	for key in keys:
		result.set(key, ClassDB.class_get_integer_constant(cls, key))
	return result
