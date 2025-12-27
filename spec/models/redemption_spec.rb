require 'rails_helper'

RSpec.describe Redemption do
  it "reduces user points and perk stock" do
    user = User.create!(email: "A@B.COM", points_balance: 100)
    perk = Perk.create!(name: "Coffee", cost: 30, stock: 2)

    Redemption.create!(user: user, perk: perk)

    user.reload
    perk.reload

    expect(user.points_balance).to eq(70)
    expect(perk.stock).to eq(1)
  end
end
