require "aoc_client"

module Solutions

	module Year2026

		class Day02

			YEAR = 2026
			DAY = 2
			WAYPOINTS = "roygbv"
			# Starting at red, each colour is the furthest from the one before it
			FURTHEST_FIRST = "rvbgyo"

			def part1(input)
				position = 0

				parse_input(input).sum do |color|
					distance = ((WAYPOINTS.index(color) - position - 1) % WAYPOINTS.size) + 1
					position = (position + distance) % WAYPOINTS.size
					distance
				end
			end

			def part2(input)
				rearranged = parse_input(input).sort_by { |color| FURTHEST_FIRST.index(color) }
				part1(rearranged.join)
			end

			private

			def parse_input(input)
				input.strip.chars
			end

		end

	end

end
