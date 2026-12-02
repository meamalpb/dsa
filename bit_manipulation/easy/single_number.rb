# frozen_string_literal: true

# bit_manipulation/easy/single_number.rb

# Problem
# https://leetcode.com/problems/single-number/
# @param {Integer[]} nums
# @return {Integer}
def single_number(nums)
  r = 0
  nums.each { |x| r ^= x }
  r
end

if __FILE__ == $PROGRAM_NAME
  nums = [2, 2, 1]
  single_number(nums)
end
