require "aoc_client"

module Solutions

	module Year2026

		class Day04

			YEAR = 2026
			DAY = 4
			UNKNOWN = "?"

			def part1(input)
				parse_input(input).sum { |barcode| instructions_needed(barcode) }
			end

			def part2(input)
				instructions_needed(parse_input(input).join)
			end

			private

			def parse_input(input)
				input.lines.map(&:chomp).reject(&:empty?)
			end

			# The shortest instruction sequence that, repeated, can produce the barcode.
			# A sequence as long as the barcode always fits, so this never returns nil.
			def instructions_needed(barcode)
				(1..barcode.size).find { |size| fits?(barcode, size) }
			end

			# Walk along the barcode, writing down the instructions as we learn them.
			# Position i is produced by instruction i % size: the first known colour there
			# sets that instruction, and any later colour on it must match.
			def fits?(barcode, size)
				instructions = Array.new(size)

				barcode.each_char.with_index.all? do |colour, i|
					next true if colour == UNKNOWN

					instructions[i % size] ||= colour
					instructions[i % size] == colour
				end
			end

		end

	end

end
