class CreateTables < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email
      t.integer :points_balance, default: 0
      t.timestamps
    end

    create_table :perks do |t|
      t.string :name
      t.integer :cost, default: 0
      t.integer :stock, default: 0
      t.timestamps
    end

    create_table :redemptions do |t|
      t.references :user
      t.references :perk
      t.timestamps
    end
  end
end
