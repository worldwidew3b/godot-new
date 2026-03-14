extends Node3D
@onready var animation: AnimationPlayer = $AnimationPlayer
@onready var audio: AudioStreamPlayer = $AudioStreamPlayer



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animation.play('idle')

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		audio.play()
		animation.play('shoot', -1, 1.5)
