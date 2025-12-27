require "rails_helper"

RSpec.describe "Redemptions", type: :request do
  describe ".create" do
      it "redeeming perk reduces user point balance and stock balance" do
        user = User.create!(email: "A@B.COM", points_balance: 100)
        perk = Perk.create!(name: "Coffee", cost: 30, stock: 2)
        post user_redemptions_path(user), params: { perk_id: perk.id }, as: :json
        body = JSON.parse(response.body)
        expect(body["points_balance"]).to eq(70)
        expect(body["perk_stock"]).to eq(1)
      end

      it "returns message that perk is out of stock" do
        user = User.create!(email: "A@B.COM", points_balance: 100)
        perk = Perk.create!(name: "Coffee", cost: 30, stock: 0)
        post user_redemptions_path(user), params: { perk_id: perk.id }, as: :json
        body = JSON.parse(response.body)
        expect(body["error"]).to eq("Out of stock")
      end

      it "returns message that user has insufficient points" do
        user = User.create!(email: "A@B.COM", points_balance: 20)
        perk = Perk.create!(name: "Coffee", cost: 30, stock: 0)
        post user_redemptions_path(user), params: { perk_id: perk.id }, as: :json
        body = JSON.parse(response.body)
        expect(body["error"]).to eq("Insufficient points")
      end
    end
end
