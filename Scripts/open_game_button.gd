extends Button

@export var game_folder: String = "NameOfTheGame"
@export var exe_name: String = "NameOfTheGame.exe"
@export var games_root: String = "Games"

func _ready() -> void:
	pressed.connect(_on_pressed)

func _get_exe_path() -> String:
	var base_dir: String
	if OS.has_feature("editor"):
		base_dir = ProjectSettings.globalize_path("res://")
	else:
		base_dir = OS.get_executable_path().get_base_dir()
	return base_dir.path_join(games_root).path_join(game_folder).path_join(exe_name)

func _on_pressed() -> void:
	var path := _get_exe_path()
	if not FileAccess.file_exists(path):
		push_error("Executable not found: " + path)
		return
	OS.create_process(path, [])
