# frozen_string_literal: true

# bit_manipulation/easy/counting_bits.rb

# Problem
# https://leetcode.com/problems/counting-bits/
# @param {Integer} n
# @return {Integer[]}
def count_bits(n)
  dp = Array.new(n + 1, 0)
  (1..n).each do |i|
    dp[i] = dp[i >> 1] + (i & 1)
  end
  dp
end

if __FILE__ == $PROGRAM_NAME
  n = 2
  p count_bits(n)
  # tests go here
end
