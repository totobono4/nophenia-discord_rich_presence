extends Node

var drp: Node

var active_stage
var multiplayer_status: String = "offline"
var mp_init: Node
var network_client: Node
var multiplayer_presence: bool = false

func init(mod_main):
	var discord_rich_presence = mod_main.discord_rich_presence
	
	drp = Node.new()
	drp.set_name(discord_rich_presence.name)
	drp.set_script(discord_rich_presence.script)
	add_child(drp)
	
	update_rich_presence()

func init_multiplayer(mp_init: Node):
	multiplayer_presence = true
	self.mp_init = mp_init
	init_client()

func init_client():
	network_client = mp_init.network_client
	mp_init.network_client.connected_to_server.connect(on_connected_to_server)
	mp_init.network_client.disconnected_from_server.connect(on_disconnected_from_server)

func on_connected_to_server():
	multiplayer_status = "online"
	update_rich_presence()

func on_disconnected_from_server():
	multiplayer_status = "offline"
	update_rich_presence()
	network_client = null

func _process(_delta: float) -> void:
	if not network_client and mp_init and mp_init.network_client:
		init_client()

	if active_stage != game.active_stage:
		active_stage = game.active_stage
		update_rich_presence()

func update_rich_presence():
	if not active_stage:
		return
	drp.set_activity({"details": multiplayer_status, "state": tr(active_stage.stage_name).replace(" ", "_").to_lower()})
