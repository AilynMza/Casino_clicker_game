extends Control

var save_path = "user://userdata.save"

var chips  = 0
var amount_per_click = 1

signal chips_changed
signal chip_clicked

func _ready() -> void:
	load_data()
	emit_signal("chips_changed", chips)

func save_data():
	var data = {
		"chips": chips,
	}
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(data)
	file.close()
	
func load_data():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		var data = file.get_var()
		file.close()
		if typeof(data) == TYPE_DICTIONARY:
			chips = data.get("chips", 0)
		else:
			save_data()

func _on_click_button_button_down() -> void:
	chips += amount_per_click
	emit_signal("chips_changed", chips)
	emit_signal("chip_clicked", amount_per_click)
	save_data()
