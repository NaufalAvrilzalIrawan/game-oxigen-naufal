extends Node2D
var barier = preload("res://player/magic.tscn")
var ayaMagic = null


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MusicManager.bgm()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("shield"):
		shield_on()
		

func shield_on() -> void:
	MusicManager.magic()
	if ayaMagic:
		ayaMagic.queue_free()
		ayaMagic = null
	else:
		ayaMagic = barier.instantiate()
		$player.add_child(ayaMagic)
		ayaMagic.position = Vector2.ZERO
		await get_tree().create_timer(0.5).timeout
		if ayaMagic:
			ayaMagic.queue_free()
			ayaMagic = null
