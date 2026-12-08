require "aoc_client"

module Solutions

	module Year2026

		class Day05

			YEAR = 2026
			DAY = 5
			PRESSES = 3
			DIGITS = 4

			class Calculator

				attr_reader :display

				def initialize(display = 0)
					@display = display
				end

				# [A]: a displayed 0 is replaced, since "0" + "3" reads as 3
				def type(a)
					@display = "#{display}#{a}".to_i
				end

				# [*A]
				def multiply(a)
					@display *= a
				end

				# [/A]: Integer#/ rounds down
				def divide(a)
					@display /= a
				end

				# [A->B]
				def replace(a, b)
					@display = display.to_s.gsub(a.to_s, b.to_s).to_i
				end

				# [oct]
				def oct
					@display = display.to_s(8).to_i
				end

				# [bksp]: a single digit becomes 0
				def backspace
					@display /= 10
				end

			end

			EXAMPLE_BUTTONS = [
				->(calculator) { calculator.type(9) },          # [9]
				->(calculator) { calculator.multiply(9) },      # [*9]
				->(calculator) { calculator.divide(2) },        # [/2]
				->(calculator) { calculator.replace(1, 9) },    # [1->9]
				->(calculator) { calculator.oct },              # [oct]
				->(calculator) { calculator.backspace }         # [bksp]
			].freeze

			BUTTONS = [
				->(calculator) { calculator.multiply(9) },      # [*9]
				->(calculator) { calculator.backspace },        # [bksp]
				->(calculator) { calculator.replace(1, 9) },    # [1->9]
				->(calculator) { calculator.type(9) },          # [9]
				->(calculator) { calculator.replace(0, 6) },    # [0->6]
				->(calculator) { calculator.multiply(8) },      # [*8]
				->(calculator) { calculator.type(2) },          # [2]
				->(calculator) { calculator.divide(3) },        # [/3]
				->(calculator) { calculator.oct }               # [oct]
			].freeze

			# Every sequence of up to 3 presses (the same button can be pressed more than once),
			# each on a fresh calculator showing 0; store each distinct display, then add them up
			def part1(buttons)
				results = (0..PRESSES).flat_map do |count|
					buttons.repeated_permutation(count).map do |presses|
						calculator = Calculator.new
						presses.each { |button| button.call(calculator) }
						calculator.display
					end
				end

				results.uniq.sum
			end

			# Any number of presses. Starting from 0, press every button on every newly reached
			# display until nothing new turns up, then add up every distinct display reached.
			# A press that would need more than 4 digits has no effect, so it reaches nothing new.
			def part2(buttons)
				reached = Set[0]
				to_explore = [0]

				while (display = to_explore.shift)
					buttons.each do |button|
						calculator = Calculator.new(display)
						button.call(calculator)
						next if calculator.display.digits.size > DIGITS || reached.include?(calculator.display)

						reached << calculator.display
						to_explore << calculator.display
					end
				end

				reached.sum
			end

		end

	end

end
