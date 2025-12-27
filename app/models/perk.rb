class Perk < ApplicationRecord
  has_many :redemptions

  validates :name, presence: true

  def in_stock?
    stock.to_i > 0
  end

  def decrease_stock!
    self.stock = stock.to_i - 1
    save!
  end
end