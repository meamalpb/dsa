# frozen_string_literal: true

# graphs/medium/rotting_oranges.rb

# Problem
# https://leetcode.com/problems/rotting-oranges/
# @param {Integer[][]} grid
# @return {Integer}
def oranges_rotting(grid)
  fresh = 0
  q = []
  row = grid.length
  col = grid[0].length
  (0...row).each do |i|
    (0...col).each do |j|
      fresh += 1 if grid[i][j] == 1
      q << [i, j] if grid[i][j] == 2
    end
  end
  return 0 if fresh.zero?

  head = 0
  time = 0
  directions = [[0, 1], [1, 0], [-1, 0], [0, -1]]

  while head < q.length && fresh.positive?
    size = q.length - head
    size.times do
      i, j = q[head]
      head += 1
      directions.each do |d|
        x = i + d[0]
        y = j + d[1]
        next unless x >= 0 && x < row && y >= 0 && y < col && grid[x][y] == 1

        grid[x][y] = 2
        q << [x, y]
        fresh -= 1
      end
    end
    time += 1
  end
  return time if fresh.zero?

  -1
end

if __FILE__ == $PROGRAM_NAME
  grid = [[2, 1, 1], [0, 1, 1], [1, 0, 1]]
  p oranges_rotting(grid)
end
