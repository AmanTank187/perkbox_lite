class RedemptionsController < ApplicationController
  def create
    user = User.find(params["user_id"])
    perk = Perk.find(redemption_params["perk_id"])

    redemption = RedeemPerk.call(user, perk)

    render json: {
      ok: true,
      redemption_id: redemption.id,
      points_balance: user.reload.points_balance,
      perk_stock: perk.reload.stock
    }, status: :created

    rescue Perk::OutOfStockError => e
      render json: { error: e.message }, status: :unprocessable_entity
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
