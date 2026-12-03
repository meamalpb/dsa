# frozen_string_literal: true

# graphs/medium/pacific_atlantic_water_flow.rb

# Problem
# https://leetcode.com/problems/pacific-atlantic-water-flow/
# @param {Integer[][]} heights
# @return {Integer[][]}
require 'set'
def pacific_atlantic(heights)
  row = heights.length
  col = heights[0].length
  pac = Set.new
  atl = Set.new
  res = []

  dfs = lambda { |r, c, visit, pre|
    return if r.negative? || r >= row || c.negative? || c >= col || heights[r][c] < pre || visit.include?([r, c])

    visit.add([r, c])
    dfs.call(r + 1, c, visit, heights[r][c])
    dfs.call(r - 1, c, visit, heights[r][c])
    dfs.call(r, c + 1, visit, heights[r][c])
    dfs.call(r, c - 1, visit, heights[r][c])
  }

  (0...col).each do |c|
    dfs.call(0, c, pac, heights[0][c])
    dfs.call(row - 1, c, atl, heights[row - 1][c])
  end
  (0...row).each do |r|
    dfs.call(r, 0, pac, heights[r][0])
    dfs.call(r, col - 1, atl, heights[r][col - 1])
  end
  # rubocop:disable Style/CombinableLoops
  (0...row).each do |r|
    (0...col).each do |c|
      res << [r, c] if pac.include?([r, c]) && atl.include?([r, c])
    end
  end
  # rubocop:enable Style/CombinableLoops
  res
end

if __FILE__ == $PROGRAM_NAME
  heights = [[1, 2, 2, 3, 5], [3, 2, 3, 4, 4], [2, 4, 5, 3, 1], [6, 7, 1, 4, 5], [5, 1, 1, 2, 4]]
  p pacific_atlantic(heights)
  # tests go here
end
