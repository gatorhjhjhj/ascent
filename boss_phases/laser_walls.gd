extends Node

@onready var one: Area2D = $"laser wall"
@onready var two: Area2D = $"laser wall2"
@onready var three: Area2D = $"laser wall3"
@onready var four: Area2D = $"laser wall4"
@onready var five: Area2D = $"laser wall5"
@onready var six: Area2D = $"laser wall6"
@onready var seven: Area2D = $"laser wall7"
@onready var eight: Area2D = $"laser wall8"

func _ready() -> void:
	await get_tree().process_frame  # Ensure all nodes are initialized

	# Connect signals
	one.connect("finished", Callable(self, "_on_one_done"))
	two.connect("finished", Callable(self, "_on_two_done"))
	three.connect("finished", Callable(self, "_on_three_done"))
	four.connect("finished", Callable(self, "_on_four_done"))
	five.connect("finished", Callable(self, "_on_five_done"))
	six.connect("finished", Callable(self, "_on_six_done"))
	seven.connect("finished", Callable(self, "_on_seven_done"))
	
	one.start()

# Callbacks to start the next laser when one finishes
func _on_one_done(): two.start()
func _on_two_done(): three.start()
func _on_three_done(): four.start()
func _on_four_done(): five.start()
func _on_five_done(): six.start()
func _on_six_done(): seven.start()
func _on_seven_done(): eight.start()
