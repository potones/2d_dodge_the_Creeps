extends Node

@export var Mob : PackedScene
var score

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#new_game()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func game_over() -> void:
	# print("sax")
	$ScoreTimer.stop()
	$MobTimer.stop()
	$HUD.show_game_over()
	$Music.stop()
	$DeathSound.play()
	
func new_game():
	score = 0
	$Player.start($StartPosition.position)
	$StartTimer.start()
	$HUD.update_score(score)
	$HUD.show_message("Get Ready")
	$DeathSound.stop()
	$Music.play()

func _on_start_timer_timeout() -> void:
	$MobTimer.start()
	$ScoreTimer.start()


func _on_score_timer_timeout() -> void:
	score += 1
	$HUD.update_score(score)


func _on_mob_timer_timeout() -> void:
	# Path2D 상의 임의의 위치를 ​​선택합니다.
	$MobPath/MobSpawnLocation.progress = randi()
	
	# Mob 인스턴스를 생성하고 씬에 추가합니다.
	var mob = Mob.instantiate()
	add_child(mob)
	
	#  Mob의 방향을 경로 방향에 수직으로 설정합니다.
	var direction = $MobPath/MobSpawnLocation.rotation + PI / 2
	
	# Mob의 위치를 ​​임의의 위치로 설정합니다.
	mob.position = $MobPath/MobSpawnLocation.position
	
	# 방향에 무작위성을 추가합니다.
	direction += randf_range(-PI / 4, PI / 4)
	mob.rotation = direction
	
	# 속도를 선택합니다.
	mob.set_linear_velocity(Vector2(randf_range(mob.min_speed, mob.max_speed), 0).rotated(direction))
