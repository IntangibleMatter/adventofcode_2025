#!/usr/bin/env -S godot --headless -s
extends SceneTree

var dialpos: int = 50
var dialmin: int = 0
var dialmax: int = 100

var rotations: Array[String]
var count: int = 0


func _init() -> void:
	var f := FileAccess.open("./input.txt", FileAccess.READ)
	rotations.assign(f.get_as_text().split("\n", false))

	for rot in rotations:
		if rot[0] == "L":
			var val := rot.to_int()  #int(rot.trim_prefix("L"))
			dialpos -= val
		elif rot[0] == "R":
			var val := rot.to_int()  #int(rot.trim_prefix("R"))
			dialpos += val

		dialpos = wrapi(dialpos, dialmin, dialmax)

		if dialpos == 0:
			count += 1

		printt(rot, dialpos)

	prints("count", count)

	quit()
