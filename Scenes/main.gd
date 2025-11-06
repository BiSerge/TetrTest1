class_name Main
extends Node2D

@onready var spawner: Node2D = $Spawner
@onready var block_main: Node2D = $BlockMain

@onready var l_block_scene: PackedScene = load("res://Scenes/l_block.tscn")
@onready var s_block_scene: PackedScene = load("res://Scenes/s_block.tscn")

var step: int = 32

var l_block: Node2D
var s_block: Node2D


func _on_but_new_pressed() -> void:
	block_main.position = spawner.position
	
	s_block = s_block_scene.instantiate()
	block_main.add_child(s_block)
	s_block.on_stop_falling.connect(Callable(self, "on_stop_falling_emit"))
	
	$Hud/Label.text = "Падает."
	$Hud/ButNew.disabled = true


func on_stop_falling_emit() -> void:
	$Hud/Label.text = "Упал!!!"
	$Hud/ButNew.disabled = false
	
	for kub: Kub in $BlockMain/SBlock/Kubs.get_children():
		kub.reparent($KubsMain)
	s_block.queue_free()
