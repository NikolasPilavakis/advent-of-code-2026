require "rspec"
require "solutions/year2026/day05"

RSpec.describe Solutions::Year2026::Day05 do
	subject(:solution) { described_class.new }

	let(:actual_input) { AOCClient.fetch_input(described_class::YEAR, described_class::DAY) }

	describe "constants" do
		it "has the correct year" do
			expect(described_class::YEAR).to eq(2026)
		end

		it "has the correct day" do
			expect(described_class::DAY).to eq(5)
		end
	end

	describe "#part1" do
		context "with example input" do
			it "returns the expected result" do
				expect(solution.part1(described_class::EXAMPLE_BUTTONS)).to eq(4268)
			end
		end

		context "with actual input" do
			it "returns the correct answer" do
				part1_answer = AOCClient.fetch_answer(described_class::YEAR, described_class::DAY, 1)
				expect(solution.part1(described_class::BUTTONS)).to eq(part1_answer)
			end
		end
	end

	describe "#part2" do
		context "with example input" do
			it "returns the expected result" do
				expect(solution.part2(described_class::EXAMPLE_BUTTONS)).to eq(35_332_647)
			end
		end

		context "with actual input" do
			it "returns the correct answer" do
				part2_answer = AOCClient.fetch_answer(described_class::YEAR, described_class::DAY, 2)
				expect(solution.part2(described_class::BUTTONS)).to eq(part2_answer)
			end
		end
	end
end
