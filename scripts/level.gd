extends Node2D

@onready var nut = $Nut
@onready var barrier = $Barrier
@onready var endBarrier = $Carrot/Barrier
@onready var start = $Start
@onready var carrot = $Carrot

@onready var pauseMenu = $CanvasLayer/Pause
@onready var timer = $CanvasLayer/Timer

var time = 0.0
var best = ""

func _ready() -> void:
	RenderingServer.set_default_clear_color(Color("9ce9ff"))
	nut.global_position = start.global_position
	
	Global.current = scene_file_path.get_file().to_int() - 1 # for playing from godot editor
	
	if Global.times.has(Global.current + 1):
		best = "\nBest: " + Global.timeDisplay(Global.times[Global.current + 1])
	
	carrot.reached.connect(
		func():
			Global.win(time)
	)

func _process(delta: float) -> void:
	time += delta
	timer.text = Global.timeDisplay(time) + best
	barrier.global_position.y = nut.global_position.y
	if carrot.barrierEnabled:
		endBarrier.global_position.y = nut.global_position.y
	
	if Input.is_action_just_pressed("restart"):
		get_tree().reload_current_scene.call_deferred()

func _on_resume_pressed() -> void:
	get_tree().paused = false
	pauseMenu.hide()

func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file.call_deferred("res://scenes/main.tscn")

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene.call_deferred()
