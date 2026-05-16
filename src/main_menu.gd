extends Node2D

var gameplay_scene = preload("uid://yqpaetmc8mms").instantiate()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$CanvasLayer/Exit_Button.text = "Exit"
	$CanvasLayer/Settings_Button.text = "Settings"
	$CanvasLayer/Start_Button.text = "Start"
	$Settings/Min_Speed/Min_Slider.value = Global.minimum_speed
	$Settings/Max_Speed/Max_Slider.value = Global.maximum_speed

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_start_button_pressed() -> void:
	get_tree().root.add_child(gameplay_scene)
	get_tree().root.get_node("Main").queue_free()
	await get_tree().process_frame


func _on_settings_button_pressed() -> void:
	$CanvasLayer.hide()
	$Settings.show()
	
	


func _on_button_pressed() -> void:
	$Settings.hide()
	$CanvasLayer.show()




func _on_min_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		Global.minimum_speed = $Settings/Min_Speed/Min_Slider.value


func _on_max_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		Global.maximum_speed = $Settings/Max_Speed/Max_Slider.value
