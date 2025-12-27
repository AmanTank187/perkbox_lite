require "rails_helper"

RSpec.describe RedeemPerk do
  include ActiveJob::TestHelper
  describe ".call" do
    it "creates a redemption record, calculates user points balance and perk stock" do
      user = User.create!(email: "A@B.COM", points_balance: 100)
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 2)

      expect { RedeemPerk.call(user, perk) }.to change(Redemption, :count).by(1)
      expect(user.points_balance).to eq(70)
      expect(perk.stock).to eq(1)
    end

    it "If perk cost is greater than 1000, trigger alert" do
      user = User.create!(email: "A@B.COM", points_balance: 2000)
      perk = Perk.create!(name: "TV", cost: 1000, stock: 2)

      expect { RedeemPerk.call(user, perk) }.to have_enqueued_mail(AdminMailer, :big_redemption_alert)
    end
  end
end
