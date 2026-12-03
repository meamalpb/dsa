# frozen_string_literal: true

# backtracking/medium/subsets_ii.rb

# Problem
# https://leetcode.com/problems/subsets-ii/
# @param {Integer[]} nums
# @return {Integer[][]}
def subsets_with_dup(nums)
  r = []
  nums.sort!
  dfs = lambda do |i, subset|
    return r.append(subset.clone) if i == nums.length

    subset << nums[i]
    dfs.call(i + 1, subset)
    subset.pop
    i += 1 while i + 1 < nums.length && nums[i] == nums[i + 1]
    dfs.call(i + 1, subset)
  end
  dfs.call(0, [])
  r
end

if __FILE__ == $PROGRAM_NAME
  nums = [1, 2, 2]
  p subsets_with_dup(nums)
end
