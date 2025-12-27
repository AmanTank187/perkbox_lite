class Redemption < ApplicationRecord
  belongs_to :user
  belongs_to :perk

  def self.total_cost_for_user(user)
    where(user_id: user.id).map { |r| r.perk.cost.to_i }.sum
  end
end
