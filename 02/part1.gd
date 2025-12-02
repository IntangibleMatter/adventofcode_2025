#!/usr/bin/env -S godot --headless -s
extends SceneTree

var ranges: Array[PackedInt64Array]

var invalid: Array


func _init() -> void:
	var f := FileAccess.open("./input.txt", FileAccess.READ)
	for r: String in f.get_as_text().split(","):
		var ran: PackedInt64Array = []

		var spl := r.split("-")
		ran.append(spl[0].to_int())
		ran.append(spl[1].to_int())

		ranges.append(ran)

	for r in ranges:
		for i in range(r[0], r[1] + 1):
			var s := str(i)
			if s.length() % 2 == 0:
				@warning_ignore_start("integer_division")
				var firsthalf := s.substr(0, s.length() / 2)
				var secondhalf := s.substr(s.length() / 2, s.length() / 2)

				if firsthalf == secondhalf:
					invalid.append(i)

	prints(invalid)

	var sum: int = invalid.reduce(func(a: int, b: int) -> int: return a + b, 0)
	print(sum)

	quit()
