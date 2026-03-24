extends CharacterBody2D
var monstervelocity = 50

func _ready() -> void:
	$AnimatedSprite2D.play("idle")
	$AnimatedSprite2D.flip_h = true
	
	
	
func _physics_process(_delta):
	if $RayCast2D.is_colliding():
		var body = $RayCast2D.get_collider()
		if body.is_in_group("player"):
			$AnimatedSprite2D.play("attack")
			velocity.x = -monstervelocity
		move_and_slide()
		
	else:
		$AnimatedSprite2D.play("idle")
		
func detectar():
	for i in get_slide_collision_count():
		var obj = get_slide_collision(i).get_collider()
		if obj.is_in_group("player"):
			obj.damage(global_position.x)
			


func _dead():
	set_physics_process(false)
	$AnimatedSprite2D.play("dead1")
	await $AnimatedSprite2D.animation_finished
	queue_free()
	
