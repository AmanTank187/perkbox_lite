class User < ApplicationRecord
  class InsufficientPointsError < StandardError; end
  has_many :redemptions
  has_many :perks, through: :redemptions

  before_save :normalize_email

  def normalize_email
    self.email = email.to_s.strip.downcase
  end

  def spend_points!(amount)
    raise InsufficientPointsError, "Insufficient points" if points_balance < amount
    decrement!(:points_balance, amount)
  end

  def add_points!(amount)
    increment!(:points_balance, amount)
  end
end
