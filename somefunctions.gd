extends CharacterBody2D

# to do integrate + fix variables
# to do figure out how to place multiple of these platforms i defined abilities to inside
# to do make some end screen
# to do make a load screen thing 

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var platform1_on = true
var platform2_on = false
var platform3_on = false
var platform2_bought = true # bought is gonna auto to true for now cuz we might not do buying
var platform3_bought = true
var z_was_pressed = false
var x_was_pressed = false
var c_was_pressed = false
var deathoutput = $deathlabel
deathoutput.text = str(deaths)

@onready var platform1 = $CollisionShape2D
@onready var platform2 = $2ndCollisionShape2D
@onready var platform3 = $3rdCollisionShape2D



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
func _platform_enable_disable():
	# Z
	if Input.is_key_pressed(KEY_Z) and not z_was_pressed:
		platform1_on = not platform1_on
		z_was_pressed = true
	elif not Input.is_key_pressed(KEY_Z):
		z_was_pressed = false

	# X
	if platform2_bought:
		if Input.is_key_pressed(KEY_X) and not x_was_pressed:
			platform2_on = not platform2_on
			x_was_pressed = true
		elif not Input.is_key_pressed(KEY_X):
			x_was_pressed = false

	# C
	if platform3_bought:
		if Input.is_key_pressed(KEY_C) and not c_was_pressed:
			platform3_on = not platform3_on
			c_was_pressed = true
		elif not Input.is_key_pressed(KEY_C):
			c_was_pressed = false
func _platform_show(): # to do add collision changes
	if platform1_on:
        platform1.show()
    else:
        platform1.hide() 
	if platform2_on:
        platform2.show()
    else:
        platform2.hide()    
	if platform3_on:
        platform3.show()
    else:
        platform3.hide()        