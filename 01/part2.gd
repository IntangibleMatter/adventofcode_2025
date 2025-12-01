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
		var diff: int = 0
		if rot[0] == "L":
			var val := rot.to_int()  #int(rot.trim_prefix("L"))
			diff -= val
		elif rot[0] == "R":
			var val := rot.to_int()  #int(rot.trim_prefix("R"))
			diff += val

		while diff != 0:
			dialpos = wrapi(dialpos + sign(diff), dialmin, dialmax)
			diff -= sign(diff)
			if dialpos == 0:
				count += 1

		printt(rot, dialpos)

	prints("count", count)

	quit()
