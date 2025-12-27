class Redemption < ApplicationRecord
  belongs_to :user
  belongs_to :perk

  validate :check_perk_is_in_stock
  validate :check_user_points_balance

  def self.total_cost_for_user(user)
    where(user_id: user.id).map { |r| r.perk.cost.to_i }.sum
  end

  private

  def check_perk_is_in_stock
    if perk.stock <= 0
      errors.add(:base, "perk is out of stock")
    end
  end

  def check_user_points_balance
    if user.points_balance < perk.cost
      errors.add(:base, "user does not have enough points to redeem perk")
    end
  end
end
