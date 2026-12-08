require "rspec"
require "solutions/year2026/day04"

RSpec.describe Solutions::Year2026::Day04 do
	subject(:solution) { described_class.new }

	let(:actual_input) { AOCClient.fetch_input(described_class::YEAR, described_class::DAY) }

	describe "constants" do
		it "has the correct year" do
			expect(described_class::YEAR).to eq(2026)
		end

		it "has the correct day" do
			expect(described_class::DAY).to eq(4)
		end
	end

	describe "#part1" do
		context "with example input" do
			{
				"rgbrgbrgbr" => 3,
				"?rv" => 2,
				"o??v???y" => 5,
				"??bg?v??" => 4,
				"??b?????" => 1,
				"???" => 1
			}.each do |barcode, instructions|
				it "returns #{instructions} for #{barcode}" do
					expect(solution.part1(barcode)).to eq(instructions)
				end
			end

			it "returns 16 for the whole example" do
				example_input_part_one = AOCClient.fetch_example(described_class::YEAR, described_class::DAY, 1)
				expect(solution.part1(example_input_part_one)).to eq(16)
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
			it "returns 29 for the whole example as one barcode" do
				example_input = AOCClient.fetch_example(described_class::YEAR, described_class::DAY, 1)
				expect(solution.part2(example_input)).to eq(29)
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
