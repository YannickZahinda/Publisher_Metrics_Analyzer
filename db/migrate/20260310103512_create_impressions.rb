class CreateImpressions < ActiveRecord::Migration[8.0]
  def change
    create_table :impressions do |t|
      t.references :campaign, null: false, foreign_key: true
      t.integer :impressions
      t.integer :clicks
      t.decimal :revenue
      t.date :date

      t.timestamps
    end
  end
end
