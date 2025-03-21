class CreateUserResults < ActiveRecord::Migration[8.0]
  def change
    create_table :user_results do |t|
      t.integer :total_hardness
      t.integer :total_chlorine
      t.integer :free_chlorine
      t.integer :bromine
      t.integer :total_alkalinity
      t.integer :cyanuric_acid
      t.integer :ph
      t.integer :gallons_of_water
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
