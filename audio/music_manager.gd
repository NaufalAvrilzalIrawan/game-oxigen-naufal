extends Node2D

@onready var _bgm = $Bgm
@onready var _gameover = $Gameover
@onready var _hurt = $Hurt
@onready var _pickup = $Pickup
@onready var _magic = $Magic

func bgm():
	if !_bgm.playing:
		_bgm.play()
	
func gameover():
	if _bgm.playing:
		_bgm.stop()
	_gameover.play()

func pickup():
	_pickup.play()

func hurt():
	_hurt.play()
	
func magic():
	_magic.play()
