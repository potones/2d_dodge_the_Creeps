extends RigidBody2D

@export var min_speed = 150 # Minimum speed range.
@export var max_speed = 250 # Maximum speed range.
var mob_types = ["walk", "swim", "fly"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# 세 가지 애니메이션(걷기,수영,날기) 중 랜덤선택
	$AnimatedSprite2D.animation = mob_types[randi() % mob_types.size()]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
