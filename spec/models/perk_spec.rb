require 'rails_helper'

RSpec.describe Perk do
  describe "#in_stock?" do
    it "Check perk is in stock" do
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 2)

      expect(perk.in_stock?).to be true
    end

    it "Check perk is not in stock" do
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 0)

      expect(perk.in_stock?).to be false
    end
  end

  describe "#decrease_stock!" do
    it "Perk stock can be decreased when used" do
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 2)
      perk.decrease_stock!
      expect(perk.stock).to eq(1)
    end

    it "An error is raised if stock is decreased and there is no more stock" do
      perk = Perk.create!(name: "Coffee", cost: 30, stock: 0)

      expect { perk.decrease_stock! }.to raise_error("Out of stock")
    end
  end
end
