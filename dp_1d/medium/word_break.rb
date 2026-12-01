# frozen_string_literal: true

# dp_1d/medium/word_break.rb

# Problem
# https://leetcode.com/problems/word-break/
# @param {String} s
# @param {String[]} word_dict
# @return {Boolean}
def word_break(s, word_dict)
  n = s.length
  dp = Array.new(n + 1, false)
  dp[n] = true
  (n - 1).downto(0).each do |i|
    word_dict.each do |w|
      dp[i] = dp[i + w.length] if i + w.length <= n && s[i, w.length] == w
      break if dp[i]
    end
  end
  p dp
  dp.first
end

if __FILE__ == $PROGRAM_NAME
  s = 'leetcode'
  word_dict = %w[leet code]
  word_break(s, word_dict)
  # tests go here
end
