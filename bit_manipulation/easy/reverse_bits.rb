# frozen_string_literal: true

# bit_manipulation/easy/reverse_bits.rb

# Problem
# https://leetcode.com/problems/reverse-bits/
# @param {Integer} n
# @return {Integer}
def reverse_bits(n)
  result = 0

  32.times do
    result = (result << 1) | (n & 1)
    n >>= 1
  end

  result
end

if __FILE__ == $PROGRAM_NAME
  # tests go here
end
