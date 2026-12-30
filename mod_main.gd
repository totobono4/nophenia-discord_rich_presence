extends Node

const MOD_DIR := "totobono4-discord_rich_presence"
const LOG_NAME := "totobono4-discord_rich_presence:Log "

var mod_dir_path := "res://mods-unpacked/totobono4-discord_rich_presence"
var scripts_dir_path := mod_dir_path.path_join("scripts")

var rich_presence_script : Script = load(scripts_dir_path.path_join("reach_presence.gd"))
var rich_presence_name := "reach_presence"
var rich_presence: Node

func _init() -> void:
	print(LOG_NAME, "Initialization..")
	
	
	
	print(LOG_NAME, "Initialized.")
