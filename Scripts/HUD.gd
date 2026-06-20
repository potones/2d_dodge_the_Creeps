extends CanvasLayer

signal start_game

func show_message(text):
	$MessageLabel.text = text
	$MessageLabel.show()
	$MessageTimer.start()

func show_game_over():
	show_message("Game Over")
	await $MessageTimer.timeout
	$StartButton.show()
	$MessageLabel.text = "Dodge the\nCreeps!"
	$MessageLabel.show()

# 플레이어가 게임에서 졌을 때 호출됩니다. 
# 2초 동안 "게임 오버" 메시지가 표시된 후 타이틀 화면으로 돌아가 "시작" 버튼이 나타납니다.
func update_score(score):
	$ScoreLabel.text = str(score)

func _on_message_timer_timeout():
	$MessageLabel.hide()	
	
func _on_start_button_pressed() -> void:
	$StartButton.hide()
	emit_signal("start_game")
