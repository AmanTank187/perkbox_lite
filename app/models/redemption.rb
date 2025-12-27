class Redemption < ApplicationRecord
  belongs_to :user
  belongs_to :perk

  def self.total_cost_for_user(user)
    where(user_id: user.id).preload(:perk).sum { |r| r.perk.cost.to_i }
  end
end
