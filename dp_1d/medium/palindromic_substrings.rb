# frozen_string_literal: true

# dp_1d/medium/palindromic_substrings.rb

# Problem
# https://leetcode.com/problems/palindromic-substrings/
# @param {String} s
# @return {Integer}
require 'set'
def count_substrings(s)
  res = Set.new
  (0..s.length - 1).each do |i|
    l = i
    r = i
    while l >= 0 && r < s.length && s[l] == s[r]
      res.add([[l, r]])
      l -= 1
      r += 1
    end
    l = i
    r = i + 1
    while l >= 0 && r < s.length && s[l] == s[r]
      res.add([l, r])
      l -= 1
      r += 1
    end
  end
  res.length
end

if __FILE__ == $PROGRAM_NAME
  s = 'abc'
  p count_substrings(s)
  s = 'aaa'
  p count_substrings(s)
end
