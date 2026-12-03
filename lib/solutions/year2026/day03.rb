require "aoc_client"

module Solutions

	module Year2026

		class Day03

			YEAR = 2026
			DAY = 3

			def part1(input)
				count_squares(parse_input(input), rotated: false)
			end

			def part2(input)
				count_squares(parse_input(input), rotated: true)
			end

			private

			def parse_input(input)
				input.lines.each_with_index.with_object(Set.new) do |(line, y), trees|
					line.each_char.with_index do |cell, x|
						trees << [x, y] if cell == "#"
					end
				end
			end

			# Each tree pairs with another tree to form one side (a, b) of a candidate square.
			# Unrotated squares only have sides along a row, so only trees in the same row are candidates.
			# Of a square's four sides (taken in turning order), exactly one has a > 0 and b >= 0,
			# so keeping only those counts each square once.
			def count_squares(trees, rotated:)
				trees_by_row = trees.group_by { |_x, y| y }

				trees.sum do |x, y|
					candidates = rotated ? trees : trees_by_row[y]

					candidates.count do |other_x, other_y|
						a = other_x - x
						b = other_y - y
						a.positive? && !b.negative? && square?(trees, x, y, a, b)
					end
				end
			end

			# (x, y) and (x + a, y + b) are already known to be trees.
			# Turning the side (a, b) by 90° gives (-b, a), which leads to the other two corners.
			def square?(trees, x, y, a, b)
				trees.include?([x + a - b, y + b + a]) && trees.include?([x - b, y + a])
			end

		end

	end

end
