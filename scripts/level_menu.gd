extends CanvasLayer

@onready var menu: Control = $Menu
@onready var restart_button: Button = $Menu/CenterContainer/VBox/RestartButton
@onready var menu_button: Button = $Menu/CenterContainer/VBox/MenuButton

func _ready() -> void:
	restart_button.pressed.connect(_on_restart_pressed)
	menu_button.pressed.connect(_on_menu_pressed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		toggle_menu()

func toggle_menu() -> void:
	menu.visible = not menu.visible
	get_tree().paused = menu.visible

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
