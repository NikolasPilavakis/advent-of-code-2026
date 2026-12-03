require "rspec"
require "solutions/year2026/day03"

RSpec.describe Solutions::Year2026::Day03 do
	subject(:solution) { described_class.new }

	let(:actual_input) { AOCClient.fetch_input(described_class::YEAR, described_class::DAY) }

	describe "constants" do
		it "has the correct year" do
			expect(described_class::YEAR).to eq(2026)
		end

		it "has the correct day" do
			expect(described_class::DAY).to eq(3)
		end
	end

	describe "#part1" do
		context "with example input" do
			{
				<<~GRID => 1,
					#...#
					.....
					.....
					.....
					#...#
				GRID
				<<~GRID => 1,
					.#..#
					.....
					.....
					.#..#
					.....
				GRID
				<<~GRID => 1,
					.....
					.....
					.##..
					.##..
					.....
				GRID
				<<~GRID => 1,
					#.###
					.##.#
					##.##
					.#.#.
					.##.#
				GRID
				<<~GRID => 2,
					#..#
					.##.
					.##.
					#..#
				GRID
				<<~GRID => 2,
					#...#
					.....
					..#.#
					.....
					#.#.#
				GRID
				<<~GRID => 2,
					#...#..
					.......
					..#...#
					.......
					#...#..
					.......
					..#...#
				GRID
				<<~GRID => 2,
					.##..
					.##.#
					.....
					#.##.
					..##.
				GRID
				<<~GRID => 5,
					#.#.#
					.....
					#.#.#
					.....
					#.#.#
				GRID
				<<~GRID => 30
					#####
					#####
					#####
					#####
					#####
				GRID
			}.each do |grid, squares|
				it "returns #{squares} for #{grid.split.join('/')}" do
					expect(solution.part1(grid)).to eq(squares)
				end
			end
		end

		context "with actual input" do
			it "returns the correct answer" do
				part1_answer = AOCClient.fetch_answer(described_class::YEAR, described_class::DAY, 1)
				expect(solution.part1(actual_input)).to eq(part1_answer)
			end
		end
	end

	describe "#part2" do
		context "with example input" do
			{
				<<~GRID => 1,
					#...#
					.....
					.....
					.....
					#...#
				GRID
				<<~GRID => 1,
					.#...
					....#
					.....
					#....
					...#.
				GRID
				<<~GRID => 1,
					..#..
					.....
					#...#
					.....
					..#..
				GRID
				<<~GRID => 1
					....#..
					.......
					#......
					.......
					......#
					.......
					..#....
				GRID
			}.each do |grid, squares|
				it "returns #{squares} for #{grid.split.join('/')}" do
					expect(solution.part2(grid)).to eq(squares)
				end
			end
		end

		context "with actual input" do
			it "returns the correct answer" do
				part2_answer = AOCClient.fetch_answer(described_class::YEAR, described_class::DAY, 2)
				expect(solution.part2(actual_input)).to eq(part2_answer)
			end
		end
	end
end
