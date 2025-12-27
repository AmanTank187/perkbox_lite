class RedeemPerk
  def self.call(user, perk)
    new(user, perk).call
  end

  def initialize(user, perk)
    @user = user
    @perk = perk
  end

  def call
    redemption = ActiveRecord::Base.transaction do
      @user.spend_points!(@perk.cost.to_i)
      @perk.decrease_stock!
      Redemption.create!(user: @user, perk: @perk)
    end
    AdminMailer.big_redemption_alert(redemption).deliver_later
    redemption
  end
end
