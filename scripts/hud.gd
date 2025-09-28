extends CanvasLayer

signal start_game

func update_score(value: int) -> void:
	$MarginContainer/Score.text = str(value)
	
func update_timer(value: int) -> void:
	$MarginContainer/Time.text = str(value)

func show_message(text: String) -> void:
	$Message.text = text
	$Message.show()
	$MessageTimer.start()

func _on_message_timer_timeout() -> void:
	$Message.hide() # Replace with function body.



func _on_start_button_pressed() -> void:
	$MarginContainer2/StartButton.hide()
	$Message.hide()
	start_game.emit() # Replace with function body.

func show_game_over() -> void:
	show_message("GAME OVER")
	await $MessageTimer.timeout
	$MarginContainer2/StartButton.show()
	$Message.text = "COIN DASH"
	$Message.show()
