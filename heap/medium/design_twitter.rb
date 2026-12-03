# frozen_string_literal: true

# heap/medium/design_twitter.rb

# Problem
# https://leetcode.com/problems/design-twitter/
# frozen_string_literal: true

require 'set'

class Twitter
  def initialize
    @time = 0
    @tweets = Hash.new { |h, k| h[k] = [] }
    @following = Hash.new { |h, k| h[k] = Set.new }
  end

  def post_tweet(user_id, tweet_id)
    @time += 1
    @tweets[user_id] << [@time, tweet_id]
  end

  def get_news_feed(user_id)
    heap = MinHeap.new
    tweet_lookup = {}

    users = @following[user_id].dup
    users.add(user_id)

    users.each do |user|
      tweets = @tweets[user]
      next if tweets.empty?

      index = tweets.length - 1
      time, tweet_id = tweets[index]

      heap.push(-time)
      tweet_lookup[time] = [user, index, tweet_id]
    end

    feed = []

    while heap.size.positive? && feed.length < 10
      time = -heap.pop

      user, index, tweet_id = tweet_lookup[time]
      feed << tweet_id

      index -= 1
      next if index.negative?

      time, tweet_id = @tweets[user][index]

      heap.push(-time)
      tweet_lookup[time] = [user, index, tweet_id]
    end

    feed
  end

  def follow(follower_id, followee_id)
    @following[follower_id].add(followee_id)
  end

  def unfollow(follower_id, followee_id)
    @following[follower_id].delete(followee_id)
  end
end

if __FILE__ == $PROGRAM_NAME
  # tests go here
end
