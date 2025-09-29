extends Area2D

@export var cutscene_name: String = "res://scenes/cutscenes/intro_cutscene.tscn"

func _ready() -> void:
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):   # make sure Player is in a "player" group
		start_cutscene()

func start_cutscene() -> void:
	# Optional: disable player input
	var player = get_tree().get_first_node_in_group("player")
	if player:
		player.set_process(false)  # or set a custom 'can_move' flag

	# Load and change to cutscene scene
	var cutscene_scene = load(cutscene_name)
	get_tree().change_scene_to_packed(cutscene_scene)
