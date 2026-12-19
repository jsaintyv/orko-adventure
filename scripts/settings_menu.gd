extends Control

@onready var slider: HSlider = %MusicVolumeSlider
@onready var value_label: Label = %VolumeValue
@onready var back_button: Button = $CenterContainer/VBox/BackButton

func _ready() -> void:
	slider.value = Settings.music_volume
	_update_value_label(slider.value)
	slider.value_changed.connect(_on_volume_changed)
	back_button.pressed.connect(_on_back_pressed)

func _on_volume_changed(value: float) -> void:
	Settings.set_music_volume(value)
	_update_value_label(value)

func _update_value_label(value: float) -> void:
	value_label.text = "%d%%" % int(round(value * 100.0))

func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
