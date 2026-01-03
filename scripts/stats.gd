extends VBoxContainer

@onready var chips_label: Label = $ChipsLabel

func _on_game_chips_changed(amount) -> void:
	chips_label.text = str(amount) + " Chips"
