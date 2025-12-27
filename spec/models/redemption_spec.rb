require 'rails_helper'

RSpec.describe Redemption do
  describe ".create" do
    # it "reduces user points and perk stock" do
    #   user = User.create!(email: "A@B.COM", points_balance: 100)
    #   perk = Perk.create!(name: "Coffee", cost: 30, stock: 2)

    #   Redemption.create!(user: user, perk: perk)

    #   user.reload
    #   perk.reload

    #   expect(user.points_balance).to eq(70)
    #   expect(perk.stock).to eq(1)
    # end

    it "do not create redemption if perk stock is equal or less than 0" do
      user = User.create!(email: "A@B.COM", points_balance: 100)
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 0)

      expect { Redemption.create!(user: user, perk: perk) }.to raise_error(ActiveRecord::RecordInvalid, "Validation failed: perk is out of stock")
    end

    it "create redemption if perk stock is more than 0" do
      user = User.create!(email: "A@B.COM", points_balance: 100)
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 1)

      expect(Redemption.create!(user: user, perk: perk)).to be_truthy
    end

    it "do not create redemption if user does not have enough points" do
      user = User.create!(email: "A@B.COM", points_balance: 20)
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 1)

      expect { Redemption.create!(user: user, perk: perk) }.to raise_error(ActiveRecord::RecordInvalid, "Validation failed: user does not have enough points to redeem perk")
    end
  end
end
