class_name Ruka_IK
extends Skeleton2D

signal send_expedition(interaction_area:InteractionArea)

enum STATES {IDLE, HANDS, KNEES, FEET, EYES}
var state_array:Array[States] = []
var anim_array:Array[String] = ["IDLE", "HANDS", "KNEES", "FEET", "EYES"]

var current_state:STATES = STATES.IDLE:
	set(value):
		_setup_current_state(value)
		current_state = value


func _ready() -> void: 
	state_array.assign(GameManager.get_class_children(self, States))
	
	current_state = STATES.IDLE


func _setup_current_state(state:STATES):
	if state > state_array.size():
		return
	
	if state > 0:
		state_array[state - 1].current_state_active = false
	
	state_array[state].current_state_active = true
	$AnimationPlayer.play("Ruka/" + anim_array[state])


func active_signal_expedition(interaction_area:InteractionArea):
	send_expedition.emit(interaction_area)
