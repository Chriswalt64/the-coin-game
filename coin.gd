extends CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready():
	randomize()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Input.is_action_just_pressed("ui_accept"):
		$AnimatedSprite2D.frame = 1
		$AnimationPlayer.play("Flip")
		
	if position.y == 540:
		velocity.y = 0


func _on_animation_player_animation_finished(anim_name):
	var victor = heads_or_tails()
	if victor <= 50:
		$AnimatedSprite2D.frame = 0
	else:
		$AnimatedSprite2D.frame = 2
	
func heads_or_tails():
	var result = randi_range(1,100)
	
	return result
	
