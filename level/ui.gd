extends Control

@export var player : Node2D
@export var health : Label
@export var coin : Label
@export var top_coin : Label
@export var top : Label
var coin_pickup : int
var health_available : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Score.top_coin = load_top_coin()
	top_coin.text = "top coin: " + str(Score.top_coin)
	
func save_top_coin(top_coin : int):
	var config = ConfigFile.new()
	config.set_value("Score", "top_coin", top_coin)
	config.save("user://score.cfg")

func load_top_coin() -> int:
	var config = ConfigFile.new()
	if config.load("user://score.cfg") == OK:
		return config.get_value("Score", "top_coin", 0)
	return 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		health_available = player.health
		coin_pickup = player.coin
	else:
		health_available = 0
	
	health.text = "health: " + str(health_available)
	coin.text = "coin: " + str(coin_pickup)
	
	Score.coin = coin_pickup
	
	if Score.coin > Score.top_coin:
		Score.top_coin = Score.coin
		save_top_coin(Score.top_coin)
		top.visible = true
