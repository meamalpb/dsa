# frozen_string_literal: true

# dp_1d/medium/maximum_product_subarray.rb

# Problem
# https://leetcode.com/problems/maximum-product-subarray/
# @param {Integer[]} nums
# @return {Integer}
def max_product(nums)
  res = nums.max
  cmax = 1
  cmin = 1
  nums.each do |i|
    if i.zero?
      cmax = 1
      cmin = 1
    end
    tmp = cmax * i
    cmax = [cmax * i, i * cmin, i].max
    cmin = [tmp, i * cmin, i].min
    res = [cmax, res].max
  end
  res
end
if __FILE__ == $PROGRAM_NAME
  nums = [2, 3, -2, 4]
  max_product(nums)
  # tests go here
end
