#!/usr/bin/env -S godot --headless -s
extends SceneTree

var ranges: Array[PackedInt64Array]

var factor_cache: Dictionary[int, PackedInt32Array]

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
			if i < 10:
				continue
			# print("\n\n", i)
			print(i)
			var s := str(i)

			var factors: PackedInt32Array

			if s.length() in factor_cache:
				factors = factor_cache.get(s.length())
			else:
				@warning_ignore_start("integer_division")
				for j in range(2, s.length() / 2 + 1):
					if s.length() % j == 0:
						factors.append(j)
				factors.append(s.length())

				factor_cache.set(s.length(), factors)

				# prints(s.length(), factors)

			for fac in factors:
				var splits: Array[String]
				var sf := s.length() / fac
				for j in fac:
					# prints("j", j, fac, sf, s.length(), j * sf, splits)
					splits.append(s.substr(j * sf, sf))

				var matches := true

				for split in splits:
					if split != splits[0] and splits.size() > 1:
						matches = false
						break
				# prints(splits, matches)

				if matches:
					invalid.append(i)
					break

	prints("invalid", invalid)

	var sum: int = invalid.reduce(func(a: int, b: int) -> int: return a + b, 0)
	print(sum)

	quit()
