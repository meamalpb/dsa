# frozen_string_literal: true

# dp_1d/medium/coin_change.rb

# Problem
# https://leetcode.com/problems/coin-change/
# @param {Integer[]} coins
# @param {Integer} amount
# @return {Integer}
def coin_change(coins, amount)
  dp = Array.new(amount + 1, Float::INFINITY)
  dp[0] = 0
  (1..amount).each do |i|
    coins.each do |k|
      dp[i] = [dp[i], 1 + dp[i - k]].min if i - k >= 0
    end
  end
  dp[amount] == Float::INFINITY ? -1 : dp[amount]
end

if __FILE__ == $PROGRAM_NAME
  coins = [1, 2, 5]
  amount = 11
  p coin_change(coins, amount)
end
