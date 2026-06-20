extends Area2D

signal hit

@export var speed = 400 # How fast the player will move (pixels/sec).
var screensize  # Size of the game window.

func _ready():
	screensize = get_viewport_rect().size
	
	# 숨겨서 안보임!	
	hide()
	
func _process(delta):
	var velocity = Vector2() # The player's movement vector.
	if Input.is_action_pressed("ui_right"):
		velocity.x += 1
	if Input.is_action_pressed("ui_left"):
		velocity.x -= 1
	if Input.is_action_pressed("ui_down"):
		velocity.y += 1
	if Input.is_action_pressed("ui_up"):
		velocity.y -= 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		$AnimatedSprite2D.play()
	else:
		$AnimatedSprite2D.stop()
	
	position += velocity * delta
	position.x = clamp(position.x, 0, screensize.x)
	position.y = clamp(position.y, 0, screensize.y)
	
	
	if velocity.x != 0:
		$AnimatedSprite2D.animation = "right"
		$AnimatedSprite2D.flip_v = false
		$AnimatedSprite2D.flip_h = velocity.x < 0
	elif velocity.y != 0:
		$AnimatedSprite2D.animation = "up"
		$AnimatedSprite2D.flip_v = velocity.y > 0
		
# 적이나 장애물에 부딪혔을 때 플레이어가 처리해야 하는 사망/충돌 로직		
func _on_body_entered(body: Node2D) -> void: #충돌 이벤트 감지
	hide() # Player disappears after being hit.
	# 해석: 게임 전체 시스템에 "플레이어가 맞았다!"라는 라디오 방송(시그널)을 보냅니다.
	# 효과: 이 신호를 받은 다른 스크립트(예: 메인 게임 관리자)가 목숨을 1개 깎거나, "Game Over" 글자를 띄우거나, 슬픈 효과음을 재생하게 만듭니다.
	emit_signal("hit")
	# 충돌 판정 끄기 (아주 중요!)
	$CollisionShape2D.set_deferred("disabled", true)


# 새 계임 시작할 때 플레이어 초기화
func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false	# 충돌 활성화 
	
