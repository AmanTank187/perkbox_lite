class RedemptionsController < ApplicationController
  def create
    user = User.find(params[:user_id])
    perk = Perk.find(params[:perk_id])

    # if perk.stock.to_i <= 0
    #   render json: { error: "out of stock" }, status: 422 and return
    # end

    # if user.points_balance.to_i < perk.cost.to_i
    #   render json: { error: "not enough points" }, status: 422 and return
    # end

    redemption = Redemption.create!(user: user, perk: perk)

    # recompute points "just in case"
    user.update!(points_balance: user.points_balance.to_i - perk.cost.to_i)

    render json: {
      ok: true,
      redemption_id: redemption.id,
      points_balance: user.points_balance,
      perk_stock: perk.stock
    }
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
end
