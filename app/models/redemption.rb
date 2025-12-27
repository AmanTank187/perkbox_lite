class Redemption < ApplicationRecord
  belongs_to :user
  belongs_to :perk

  after_create :do_side_effects

  def do_side_effects
    user.spend_points!(perk.cost.to_i)
    perk.decrease_stock!

    Rails.logger.info("Redeemed #{perk.name} by #{user.email}")

    if perk.cost.to_i > 1000
      AdminMailer.big_redemption_alert(self).deliver_now
    end
  end

  def self.total_cost_for_user(user)
    where(user_id: user.id).map { |r| r.perk.cost.to_i }.sum
  end
end