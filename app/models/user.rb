class User < ApplicationRecord
  has_many :redemptions
  has_many :perks, through: :redemptions

  before_save :normalize_email
  after_save :maybe_send_welcome

  def normalize_email
    self.email = email.to_s.strip.downcase
  end

  def maybe_send_welcome
    if saved_change_to_points_balance?
      UserMailer.welcome(self).deliver_later
    end
  end

  def spend_points!(amount)
    self.points_balance = (points_balance || 0) - amount
    save!
  end

  def add_points!(amount)
    self.points_balance = (points_balance || 0) + amount
    save!
  end
end