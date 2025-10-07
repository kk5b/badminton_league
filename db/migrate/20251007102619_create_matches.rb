class CreateMatches < ActiveRecord::Migration[7.0]
  def change
    create_table :matches do |t|
      t.bigint :winner_id, null: false
      t.bigint :loser_id, null: false
      t.timestamps
    end

    add_index :matches, :winner_id
    add_index :matches, :loser_id
    add_foreign_key :matches, :players, column: :winner_id
    add_foreign_key :matches, :players, column: :loser_id
  end
end
