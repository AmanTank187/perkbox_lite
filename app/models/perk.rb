class Perk < ApplicationRecord
  has_many :redemptions

  validates :name, presence: true

  def in_stock?
    stock.to_i > 0
  end

  def decrease_stock!
    raise "Out of stock" if stock <= 0
    decrement!(:stock)
  end
end
