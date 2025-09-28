class_name Game
extends Node2D

static var instance: Game

signal circle_clicked(circle: Circle)

@export_range(0, 1000, 1.) var score_per_click: float = 100 
@export_range(0, 100, 1.) var starting_circle_count: float = 20

@onready var score_label: ScoreLabel = %ScoreLabel
@onready var spawn_region: Control = %SpawnRegion

func _spawn_circle() -> void:
	var circle_scene: PackedScene = load("res://circle/circle.tscn")
	var circle = circle_scene.instantiate()
	
	var start_x := spawn_region.position.x
	var end_x := spawn_region.position.x + spawn_region.size.x
	var start_y := spawn_region.position.y
	var end_y := spawn_region.position.y + spawn_region.size.y
	
	var pos := Vector2(
		randf_range(start_x, end_x),
		randf_range(start_y, end_y)
	)
	
	circle.position = pos
	add_child(circle)

func _init() -> void:
	instance = self

func _ready() -> void:
	for i in range(starting_circle_count):
		_spawn_circle()
	
	circle_clicked.connect(_on_circle_clicked)

func _on_circle_clicked(_circle: Circle) -> void:
	score_label.score += int(score_per_click * randf_range(.9, 1.1))
	_spawn_circle()


func _on_clock_timeout() -> void:
	Autoload.score = score_label.score
	get_tree().change_scene_to_file("res://results_screen/results_screen.tscn")
