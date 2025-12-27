class RedemptionsController < ApplicationController
  def create
    user = User.find(params["user_id"])
    perk = Perk.find(redemption_params["perk_id"])

    redemption = Redemption.create!(user: user, perk: perk)
    user.spend_points!(perk.cost.to_i)
    perk.decrease_stock!

    if perk.cost.to_i > 1000
        AdminMailer.big_redemption_alert(self).deliver_now
    end

    render json: {
      ok: true,
      redemption_id: redemption.id,
      points_balance: user.points_balance,
      perk_stock: perk.stock
    }, status: :created
  rescue => e
    render json: { error: e.message }, status: 500
  end

  def index
    user = User.find(params[:user_id])
    redemptions = user.redemptions.order("created_at desc")

    render json: redemptions.map { |r|
      {
        id: r.id,
        perk: r.perk.name,
        cost: r.perk.cost,
        redeemed_at: r.created_at
      }
    }
  end

  private

  def redemption_params
    params.permit(:perk_id)
  end
end
