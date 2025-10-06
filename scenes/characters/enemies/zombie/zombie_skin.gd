extends Node3D

@onready var _animation_tree: AnimationTree = $AnimationTree
@onready var _state_machine: AnimationNodeStateMachinePlayback = _animation_tree.get(
		"parameters/StateMachine/playback"
)
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var _hurt_shot_path : String = "parameters/HurtShot/request"
@onready var _attack_shot_path : String = "parameters/AttackShot/request"

## Sets the model to a neutral, action-free state.
func idle():
	_state_machine.travel("idle")

func run():
	_state_machine.travel("run")

func walk():
	_state_machine.travel("walk")

func die():
	_state_machine.travel("die")

func attack():
	_animation_tree.set(_attack_shot_path, AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)

func hurt():
	_animation_tree.set(_hurt_shot_path, AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
