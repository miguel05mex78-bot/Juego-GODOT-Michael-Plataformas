extends CharacterBody2D

var velocidad = 100
var Fsalto = 200
var Fgravedad = 400

var hit = false



func _physics_process(_delta):
	velocity.y += Fgravedad*_delta
	if !hit:

		if Input.is_action_pressed("Right"):
			$detector.position.x = 10
			velocity.x = velocidad
			
		elif Input.is_action_pressed("Left"):
			velocity.x = -velocidad
			$detector.position.x = -10
			
		else:
			velocity.x = 0
			
		if is_on_floor():
			if Input.is_action_just_pressed("Jump"):
				velocity.y = -Fsalto
		  
		
		animaciones()
		
		
	move_and_slide()
	detectar_enemigos()
	

func _input(_event):
	if Input.is_action_pressed("atacar") and is_on_floor():
		set_physics_process(false)
		$AnimationPlayer.play("attack2")
		await $AnimationPlayer.animation_finished
		set_physics_process(true)
		





func animaciones():
	if is_on_floor():
		if velocity.x > 0:
			$AnimationPlayer.play("run")
			$Sprite2D.flip_h = false
			
			
		elif velocity.x < 0:
			$AnimationPlayer.play("run")
			$Sprite2D.flip_h = true
		else:
			$AnimationPlayer.play("idle1")
	else:
			
		if velocity.y < 0:
			$AnimationPlayer.play("jump")
			
		elif velocity.y > 0:
			$AnimationPlayer.play("fall")
		
func damage(pos_enemigoX):
	
	hit = true
	if  global_position.x < pos_enemigoX:
		velocity = Vector2(-85, -100)
	else:
		velocity = Vector2(100, -100)
	$AnimationPlayer.play("hurt")
	await $AnimationPlayer. animation_finished
	velocity = Vector2(0, 0)
	hit = false
		
func _on_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemigosestaticos"):
		body._dead()
func detectar_enemigos():
	for i in get_slide_collision_count():
		var obj = get_slide_collision(i).get_collider()
		if obj.is_in_group("enemigosestaticos"):
			damage(obj.global_position.x)
		


	
