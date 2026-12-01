require "aoc_client"

module Solutions

	module Year2026

		class Day01

			YEAR = 2026
			DAY = 1

			def part1(input)
				ids_by_count(input).last(3).reduce(:*)
			end

			def part2(input)
				ids_by_count(input).first(3).reduce(:*)
			end

			private

			def ids_by_count(input)
				parse_input(input)
					.tally
					.sort_by { |_id, count| count }
					.map(&:first)
			end

			def parse_input(input)
				input.split.map(&:to_i)
			end

		end

	end

end
