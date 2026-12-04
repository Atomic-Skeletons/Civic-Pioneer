class_name TownEvents
extends Node
@onready var town_checks: TownChecks = %"Town Checks"
@onready var building_controller : BuildingController = $"../Citiy Map Mask/City Map/Building Positions"

#region Hospital functions
func fancy_hospital():
	%"Fancy Hospital".show()
	%"Normal Hospital".hide()

func worse_hospital():
	%"Normal Hospital".show()
	%"Fancy Hospital".hide()

func free_hospital():
	if %"Hospital".get_node("Free").visible == false:
		%"Hospital".get_node("Free").show()
	else:
		%"Hospital".get_node("Free2").show()

func minus_hospital(amount: int):
	pass
#endregion

#region School functions
func worse_school():
	#print("school is now broken down")
	if %"School".get_node("Fancy School").visible:
		%"School".get_node("Fancy School").hide()
		%"School".get_node("Normal School").show()
	else:
		%"School".get_node("Normal School").hide()
		%"School".get_node("Rundown School").show()

func fancy_school():
	if %"School".get_node("Rundown School").visible:
		%"School".get_node("Rundown School").hide()
		%"School".get_node("Normal School").show()
	else:
		%"School".get_node("Normal School").hide()
		%"School".get_node("Fancy School").show()

func free_school():
	%"School".get_node("Free").show()

func add_school(amount: int):
	pass
#endregion

#region Park functions
func add_park():
	building_controller.spawn_building(TREE)
	building_controller.spawn_building(TREE)

func clean_park():
	pass

func dirty_park():
	pass
#endregion

#region Trees functions
const TREE = preload("uid://b4qvl2roi5wnd")

func add_tree():
	building_controller.spawn_building(TREE)

func dirty_trees():
	pass

func clean_trees():
	pass

func colorful_trees():
	pass
#endregion

#region Lake functions
@onready var lake: LakeController = %Lake
func clean_lake():
	lake.fade_out_dirty_lake()

func dirty_lake():
	lake.fade_in_dirty_lake()

func add_lake():
	%"Normal Lake".show()
#endregion

#region Home functions
const HOUSE = preload("uid://crqm50076swh5")

func oil_homes():
	var houses = get_tree().get_nodes_in_group("House")
	for i in ceil(houses.size()/2.):
		var house : HouseController = houses.get(i)
		if house:
			house.oil_up()

func more_homes():
	building_controller.spawn_building(HOUSE)

func less_homes():
	pass
#endregion

#region Miscellaneous
func add_solar_panels():
	pass

func add_center_buildings(amount: int):
	pass

func more_ads():
	if %"Ad".visible:
		%"Ad2".show()
	else:
		%"Ad".show()
	
func less_ads():
	if %"Ad2".visible:
		%"Ad2".hide()
	else:
		%"Ad".hide()

var gun_freq = 0

func more_guns():
	town_checks.has_guns = true
	gun_freq += 1
	var i = 0
	for citizen in get_tree().get_nodes_in_group("Citizen"):
		citizen.blicky_status = 1
		if i == 0:
			citizen.citizen.spin_gun(randi_range(1,2))
			citizen.get_node("Special Mood Controller").monitoring = true
			i += 1
		
func less_guns():
	town_checks.has_guns = false
	for citizen in get_tree().get_nodes_in_group("Citizen"):
		citizen.blicky_status = 0
	
func bigger_prison():
	var prison = %"Prison"
	prison.get_node("Normal Prison").hide()
	prison.get_node("Bigger Prison").show()
	prison.get_node("Happiness Controller").happiness_impact = -2
	
func more_voting_locations():
	pass
	
func less_voting_locations():
	pass

const OFFICE = preload("uid://7lvkmv7wplr0")

func more_jobs():
	building_controller.spawn_building(OFFICE)
	
func less_jobs():
	pass
	
func start_war():
	%"AdWar".show()

func free_food():
	%"Grocery Store".get_node("Free").show()

func expensive_food():
	if %"Grocery Store".get_node("Free").visible:
		%"Grocery Store".get_node("Free").hide()
#endregion

#func minus_taxes():
	#pass
