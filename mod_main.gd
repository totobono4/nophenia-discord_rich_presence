extends Node

const MOD_DIR := "totobono4-discord_rich_presence"
const LOG_NAME := "totobono4-discord_rich_presence:Log "

var mod_dir_path := "res://mods-unpacked/totobono4-discord_rich_presence"
var scripts_dir_path := mod_dir_path.path_join("scripts")

var rich_presence_script : Script = load(scripts_dir_path.path_join("rich_presence.gd"))
var rich_presence_name := "rich_presence"
var rich_presence: Node

var discord_rich_presence = {
	"script": load(scripts_dir_path.path_join("discord_rich_presence.gd")),
	"name": "discord_rich_presence"	
}

var mp_init: Node

func _init() -> void:
	print(LOG_NAME, "Initialization..")
	
	rich_presence = Node.new()
	rich_presence.set_name(rich_presence_name)
	rich_presence.set_script(rich_presence_script)
	add_child(rich_presence)
	rich_presence.init(self)
	
	print(LOG_NAME, "Initialized.")

func _ready() -> void:
	print(LOG_NAME, "Looking for com-multiplayer..")
	
	var mods = get_parent().get_children()
	for mod in mods:
		match mod.name:
			"com-multiplayer":
				print(LOG_NAME, "Found com-multiplayer mod !")
				mp_init = mod.get_children()[0]
				mp_init.client_loaded.connect(on_client_loaded)

func on_client_loaded():
	rich_presence.init_multiplayer(mp_init)
