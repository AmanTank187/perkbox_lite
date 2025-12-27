require 'rails_helper'

RSpec.describe Redemption do
  describe ".total_cost_for_user" do
    it "returns total cost of redeemed perks" do
      user = User.create!(email: "A@B.COM", points_balance: 1000)
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 2)
      perk2 = Perk.create!(name: "Tea", cost: 50, stock: 2)

      Redemption.create(user: user, perk: perk)
      Redemption.create(user: user, perk: perk2)

      debugger

      expect(Redemption.total_cost_for_user(user)).to eq(80)
    end
  end
end
