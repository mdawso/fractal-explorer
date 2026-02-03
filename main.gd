extends Node2D

@onready var texture_rect: TextureRect = %TextureRect
@onready var mandel_shadermat: ShaderMaterial = texture_rect.material
@onready var bounds_label: Label = %Bounds
@onready var max_iters_label: Label = %MaxIters
@onready var centre_label: Label = %Centre

var graph_x_bounds: Vector2 = Vector2(-2.0, 1.0)
var graph_y_bounds: Vector2 = Vector2(-1.0, 1.0)
var max_iterations: int = 75
var zoom_level: float = 1.0

const PAN_SPEED := 1
const ZOOM_SPEED := 2

func _process(delta: float) -> void:
	var x_size := graph_x_bounds.y - graph_x_bounds.x
	var y_size := graph_y_bounds.y - graph_y_bounds.x
	
	var pan_amount_x := x_size * PAN_SPEED * delta
	var pan_amount_y := y_size * PAN_SPEED * delta

	if Input.is_action_pressed("pan_down"):
		graph_y_bounds += Vector2(pan_amount_y, pan_amount_y)

	if Input.is_action_pressed("pan_up"):
		graph_y_bounds -= Vector2(pan_amount_y, pan_amount_y)

	if Input.is_action_pressed("pan_left"):
		graph_x_bounds -= Vector2(pan_amount_x, pan_amount_x)

	if Input.is_action_pressed("pan_right"):
		graph_x_bounds += Vector2(pan_amount_x, pan_amount_x)

	var zoom_factor := 1.0

	if Input.is_action_pressed("zoom_in"):
		zoom_factor = pow(1.0 / ZOOM_SPEED, delta)

	if Input.is_action_pressed("zoom_out"):
		zoom_factor = pow(ZOOM_SPEED, delta)
		
	if Input.is_action_pressed("increase_iters"):
		max_iterations += 1

	if Input.is_action_pressed("decrease_iters"):
		max_iterations -= 1

	var center_x := (graph_x_bounds.x + graph_x_bounds.y) * 0.5
	var center_y := (graph_y_bounds.x + graph_y_bounds.y) * 0.5

	if zoom_factor != 1.0:
		
		var new_x_half := x_size * 0.5 * zoom_factor
		var new_y_half := y_size * 0.5 * zoom_factor
		
		graph_x_bounds = Vector2(
			center_x - new_x_half,
			center_x + new_x_half
		)
		graph_y_bounds = Vector2(
			center_y - new_y_half,
			center_y + new_y_half
		)
		
	mandel_shadermat.set_shader_parameter("graph_x_bounds", graph_x_bounds)
	mandel_shadermat.set_shader_parameter("graph_y_bounds", graph_y_bounds)
	mandel_shadermat.set_shader_parameter("max_iterations", max_iterations)

	bounds_label.text = "Min X: " + str(graph_x_bounds.x) + ", " + "Max X: " + str(graph_x_bounds.y) + '\n' + "Min Y: " + str(graph_y_bounds.x) + ", " + "Max Y: " + str(graph_y_bounds.y)
	max_iters_label.text = str(max_iterations)
	centre_label.text = str(center_x) + " + " + str(center_y) + "i"
