class CreateCreditCards < ActiveRecord::Migration[8.0]
  def change
    create_table :credit_cards do |t|
      t.string :card_number
      t.string :expiry_date
      t.string :cvv
      t.integer :user_id

      t.timestamps
    end
  end
end
