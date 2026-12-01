extends Area2D

@onready var morte: AudioStreamPlayer = $morte

var delta2: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	delta2 += delta
	position.y+=(sin(delta2/2*PI)) 

func _on_area_entered(area: Area2D) -> void:
	morte.play(0)
	area.queue_free()
	await get_tree().create_timer(3).timeout
	get_tree().reload_current_scene()
