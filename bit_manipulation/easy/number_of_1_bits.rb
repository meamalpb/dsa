# frozen_string_literal: true

# bit_manipulation/easy/number_of_1_bits.rb

# Problem
# https://leetcode.com/problems/number-of-1-bits/
# @param {Integer} n
# @return {Integer}
def hamming_weight(n)
  c = 0
  while n != 0
    n &= n - 1
    c += 1
  end
  c
end

if __FILE__ == $PROGRAM_NAME
  n = 11
  hamming_weight(n)
end
