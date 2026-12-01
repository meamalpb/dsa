# frozen_string_literal: true

# stack/medium/evaluate_reverse_polish_notation.rb

# Problem
# https://leetcode.com/problems/evaluate-reverse-polish-notation/
# @param {String[]} tokens
# @return {Integer}
require 'set'
def eval_rpn(tokens)
  k = ['+', '*', '/', '-'].to_set
  stack = []
  tokens.each do |t|
    if k.include?(t)
      l2 = stack.pop
      l1 = stack.pop
      case t
      when '+'
        stack.push(l2 + l1)
      when '-'
        stack.push(l1 - l2)
      when '*'
        stack.push(l2 * l1)
      when '/'
        stack.push((l1.to_f / l2).truncate)
      end
    else
      stack.push(t.to_i)
    end
  end
  stack.last
end

if __FILE__ == $PROGRAM_NAME
  tokens = ['2', '1', '+', '3', '*']
  p eval_rpn(tokens)
  tokens = ['4', '13', '5', '/', '+']
  p eval_rpn(tokens)
  tokens = ['10', '6', '9', '3', '+', '-11', '*', '/', '*', '17', '+', '5', '+']
  p eval_rpn(tokens)
end
