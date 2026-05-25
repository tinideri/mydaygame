extends CanvasLayer

@export var door: Node3D

var completed_tasks := 0
var total_tasks := 4

func complete_task():
	completed_tasks += 1

	if completed_tasks >= total_tasks:
		if door:
			door.unlock_task5()
