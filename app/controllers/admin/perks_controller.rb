module Admin
  class PerksController < ApplicationController
    def import
      csv = params[:csv].to_s
      lines = csv.split("\n")

      created = 0
      lines.each do |line|
        parts = line.split(",")
        name, cost, stock = parts

        next if name.blank?

        Perk.create!(
          name: name.strip,
          cost: cost.to_i,
          stock: stock.to_i
        )

        created += 1
      end

      render json: { ok: true, created: created }
    end

    def index
      perks = Perk.all.order("created_at desc")
      render json: perks.map { |p|
        {
          id: p.id,
          name: p.name,
          cost: p.cost,
          stock: p.stock,
          redemptions: p.redemptions.count
        }
      }
    end
  end
end
