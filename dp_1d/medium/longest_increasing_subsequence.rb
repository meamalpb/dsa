# frozen_string_literal: true

# dp_1d/medium/longest_increasing_subsequence.rb

# Problem
# https://leetcode.com/problems/longest-increasing-subsequence/
# @param {Integer[]} nums
# @return {Integer}
def length_of_lis(nums)
  dp = Array.new(nums.length, 1)
  (0...nums.length).each do |i|
    (0...i).each do |j|
      next unless nums[j] < nums[i]

      dp[i] = [dp[i], dp[j] + 1].max
    end
  end
  dp.max
end

if __FILE__ == $PROGRAM_NAME
  nums = [10, 9, 2, 5, 3, 7, 101, 18]
  length_of_lis(nums)
end
