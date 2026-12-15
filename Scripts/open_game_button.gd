extends Button

@export var game_folder: String = "NameOfTheGame"
@export var exe_name: String = "NameOfTheGame.exe"
@export var games_root: String = "Games"
@export var show_local_play_option: bool = true
@export var show_itch_option: bool = false
@export var show_itch_download_option: bool = false
@export var itch_url: String = ""

func _ready() -> void:
	visible = show_local_play_option and not OS.has_feature("web")
	if visible:
		pressed.connect(_on_pressed)
	if (show_itch_option or show_itch_download_option) and itch_url.strip_edges().is_empty():
		push_warning("Set an itch.io URL for " + str(get_path()))
	if show_itch_option:
		_add_itch_button("PLAY ON ITCH.IO")
	if show_itch_download_option:
		_add_itch_button("DOWNLOAD ON ITCH.IO")

func _add_itch_button(button_text: String) -> void:
	var itch_button := Button.new()
	itch_button.text = button_text
	itch_button.custom_minimum_size.y = 44
	itch_button.disabled = itch_url.strip_edges().is_empty()
	itch_button.pressed.connect(_on_itch_pressed)
	get_parent().call_deferred("add_child", itch_button)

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
	if OS.create_process(path, []) == -1:
		push_error("Failed to start executable: " + path)

func _on_itch_pressed() -> void:
	var error := OS.shell_open(itch_url)
	if error != OK:
		push_error("Failed to open itch.io URL: " + itch_url + " (error " + str(error) + ")")
