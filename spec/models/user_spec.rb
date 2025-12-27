require 'rails_helper'

RSpec.describe User do
  describe ".spend_points!" do
    it "decrease points balance by 500" do
      user = User.create!(email: "A@B.COM", points_balance: 1000)
      user.spend_points!(500)
      expect(user.points_balance).to eq(500)
    end

    it "cannot spend points with insufficient points" do
      user = User.create!(email: "A@B.COM", points_balance: 400)
      expect { user.spend_points!(500) }.to raise_error("Insufficient points")
    end
  end

  describe ".add_points!" do
    it "increase points balance by 500" do
      user = User.create!(email: "A@B.COM", points_balance: 1000)
      user.add_points!(500)
      expect(user.points_balance).to eq(1500)
    end
  end
end
