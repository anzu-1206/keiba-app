class CreateBettingPatterns < ActiveRecord::Migration[7.2]
  def change
    create_table :betting_patterns do |t|
      t.string :name
      t.json :pattern_data
      t.integer :count
      t.integer :amount

      t.timestamps
    end
  end
end
