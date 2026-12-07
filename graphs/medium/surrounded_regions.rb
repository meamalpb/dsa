# frozen_string_literal: true

# graphs/medium/surrounded_regions.rb

# Problem
# https://leetcode.com/problems/surrounded-regions/
# @param {Character[][]} board
# @return {Void} Do not return anything, modify board in-place instead.
def solve(board)
  row = board.length
  col = board[0].length
  capture = lambda do |x, y|
    if x >= 0 && x < row && y >= 0 && y < col && board[x][y] == 'O'
      board[x][y] = 'T'
      capture.call(x + 1, y)
      capture.call(x - 1, y)
      capture.call(x, y + 1)
      capture.call(x, y - 1)
    end
  end
  (0...row).each do |i|
    (0...col).each do |j|
      capture.call(i, j) if (i.zero? || i == row - 1 || j.zero? || j == col - 1) && (board[i][j] == 'O')
    end
  end

  # rubocop:disable Style/CombinableLoops
  (0...row).each do |i|
    (0...col).each do |j|
      board[i][j] = 'X' if board[i][j] == 'O'
      board[i][j] = 'O' if board[i][j] == 'T'
    end
  end
  # rubocop:enable Style/CombinableLoops

  board
end

if __FILE__ == $PROGRAM_NAME
  board = [%w[X X X X], %w[X O O X], %w[X X O X], %w[X O X X]]
  p solve(board)
  # tests go here
end
