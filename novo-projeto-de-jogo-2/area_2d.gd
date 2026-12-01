extends Area2D
@onready var animacao: AnimatedSprite2D = $AnimatedSprite2D
@onready var pulo: AudioStreamPlayer = $pulo
@onready var celular: AudioStreamPlayer = $celular
@onready var text = $CanvasLayer/Label
@export var hspeed: float
@export var jump: float
var horas: int = 0
var yspeed: float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	yspeed=500


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	text.text = "Horas de tela: "+ str(horas)  
	if(horas<12):		
		var dx = Input.get_axis("left", "right")
		
		if(position.x<=21):
			dx=0
			if(Input.is_action_just_pressed("right")):
				dx = Input.get_axis("left", "right")
		if(dx>0):
			scale.x=abs(scale.x)
		elif(dx<0):
			scale.x = abs(scale.x)*-1
		position.x += dx*delta*hspeed

		if(dx!=0):
			animacao.play("andando")
		else:
			animacao.play("parado")
		
		position.y += yspeed * delta
		if (position.y>150):
			position.y=150
		elif(position.y == 150):
			yspeed = 0
		else:
			yspeed += gravity * delta
		if (Input.is_action_just_pressed("jump") and position.y == 150):
			pulo.play(0)
			yspeed = -jump
			
	else:
		animacao.play("vitoria")
		await get_tree().create_timer(3).timeout
		get_tree().change_scene_to_file("res://vitoria.tscn")
	


func _on_area_entered(area: Area2D) -> void:
	celular.play(0)
	area.queue_free()
	
	horas+=2
