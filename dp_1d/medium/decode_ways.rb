# frozen_string_literal: true

# dp_1d/medium/decode_ways.rb

# Problem
# https://leetcode.com/problems/decode-ways/
# @param {String} s
# @return {Integer}
def num_decodings(s)
  n = s.length
  dp = Array.new(n + 1, 0)
  return 0 if s[0] == '0'

  dp[0] = 1
  (1..n).each do |i|
    dp[i] = dp[i - 1] if s[i - 1] != '0'
    next unless i >= 2

    k = s[i - 2, 2].to_i
    dp[i] += dp[i - 2] if k > 9 && k < 27
  end
  dp.last
end

if __FILE__ == $PROGRAM_NAME
  s = '12'
  num_decodings(s)
end
