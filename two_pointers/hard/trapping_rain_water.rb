# frozen_string_literal: true

# two_pointers/hard/trapping_rain_water.rb

# Problem
# https://leetcode.com/problems/trapping-rain-water/
# @param {Integer[]} height
# @return {Integer}
def trap(height)
  l = 0
  res = 0
  r = height.length - 1
  lmax = height[l]
  rmax = height[r]
  while l < r
    if lmax < rmax
      l += 1
      lmax = [lmax, height[l]].max
      res += lmax - height[l]
    else
      r -= 1
      rmax = [rmax, height[r]].max
      res += rmax - height[r]
    end
  end
  res
end

if __FILE__ == $PROGRAM_NAME
  p trap([0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1])
  p trap([4, 2, 0, 3, 2, 5])
end
