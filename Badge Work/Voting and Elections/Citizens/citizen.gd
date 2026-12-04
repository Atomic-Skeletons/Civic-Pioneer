#@tool
class_name Citizen
extends Node2D

# DEV Buttons for showing off randomization
#@export_tool_button("Randomize Outfit") var rand_outfit_func = randomize_outfit
#@export_tool_button("Randomize Hat") var rand_hat_func = randomize_hat

# I'd like to move this to global at some point, for access in all games.
var color_palette = {
	"darkbrown": "2f1e00", 
	"darkpurple": "32003b", 
	"darkblue": "00223b", 
	"darkgreen": "343f13", 
	"purple": "553f59", 
	"burntorange": "7a5619", 
	"green": "7c8c49", 
	"lightpurple": "8f7594", 
	"steelblue": "497598",
	"darktan": "a68d62", 
	"darklime": "c3d392", 
	"blue": "79c5ff", 
	"orange": "f0ac33", 
	"tan": "ffd892", 
	"pink": "f3b5ff", 
	"lightblue": "c3e5ff", 
	"lime":"efffc0", 
	"lighttan": "ffeecf"
}

@onready var anim_player = $AnimationPlayer
@onready var anim_player2 = $AnimationPlayer2
@onready var anim_player3 = $AnimationPlayer3

var special = false
var picketing = false

const NO_OUTFIT = 4
const NO_HAT = 4

#These functions need to be split up to be a bit more usable imo, can discuss this
func randomize_outfit(range_min := 0, range_max := $Body/Outfits.get_children().size() - 1, no_outfit := NO_OUTFIT):
	# Gets all clothing sprites
	var outfit_arr = $Body/Outfits.get_children()
	# Hides all clothing sprites
	for sprite in outfit_arr:
		sprite.visible = false
	# Citizen can have no clothes
	if randi_range(0,no_outfit) == 0:
		# Chooses one random clothing sprite
		var outfit_rand = outfit_arr[randi_range(range_min, range_max)]
		# Makes that sprite visible
		outfit_rand.visible = true
		# Randomizes that sprite's color from palette
		$Body/Outfits.modulate = Color(color_palette.values().pick_random())

# Same process as randomize_outfit(), check that for comments
func randomize_hat(range_min := 0, range_max := $Body/Hats.get_children().size() - 1, no_hat := NO_HAT):
	var hat_arr = $Body/Hats.get_children()
	for sprite in hat_arr:
		sprite.visible = false
	if randi_range(0,no_hat) == 0:
		var hat_rand = hat_arr[randi_range(range_min, range_max)]
		hat_rand.visible = true
		$Body/Hats.modulate = Color(color_palette.values().pick_random())

func income_outfit(income):
	#if income is String:
		#if income == "high":
			#randomize_outfit(2,4)
		#elif income == "mid":
			#randomize_outfit(1,3)
		#elif income == "low":
			#randomize_outfit(0,2)
	#elif income is int:
	if income == 1:
		randomize_outfit(2,4,0)
	elif income == 0:
		randomize_outfit(1,2)
	elif income == -1:
		randomize_outfit(0,2)

func income_hat(income):
	#if income is String:
		#if income == "high":
			#randomize_hat(3,4)
		#elif income == "mid":
			#randomize_hat(1,2)
		#elif income == "low":
			#randomize_hat(0,1)
	#elif income is int:
	if income == 1:
		randomize_hat(3,4,0)
	elif income == 0:
		randomize_hat(1,2)
	elif income == -1:
		randomize_hat(0,1)

func update_face(manual):
	var face_arr = $Body/Faces.get_children()
	#if manual is String:
		#for sprite in face_arr:
			#sprite.visible = false
			#if name == manual.capitalize():
				#sprite.visible = true
	#elif manual is int:
	if !special:
		for sprite in face_arr:
			sprite.visible = false
		face_arr[manual-1].visible = true

func update_gun(manual):
	$GunPivot/Gun.visible = manual

func spin_gun(manual):
	if manual == 1:
		anim_player.play("spin_gun_intro1")
		anim_player.queue("spin_gun1")
	elif manual == 2:
		anim_player.play("spin_gun_intro2")
		anim_player.queue("spin_gun2")
	elif manual == 0:
		anim_player.stop()

func picket(manual):
	if manual == 1 && picketing == false:
		var sprite_arr = $PicketPivot/Picket.get_children()
		for sprite in sprite_arr:
			sprite.hide()
		sprite_arr[randi_range(0,1)].show()
		picketing = true
		anim_player2.play("picket_intro")
	elif manual == 2 && picketing == true:
		anim_player2.play_backwards("picket_intro")
		picketing = false

func special_face(manual):
	var face_arr = $Body/Faces.get_children()
	for sprite in face_arr:
		sprite.visible = false
	special = true
	face_arr[manual-1].visible = true

func helmet():
	if $Body/Hats.get_children().all(func(sprite): return sprite.visible == false):
		anim_player3.play("helmet_intro")
