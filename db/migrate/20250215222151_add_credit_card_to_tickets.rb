class AddCreditCardToTickets < ActiveRecord::Migration[8.0]
  def change
    add_reference :tickets, :credit_card, null: false, foreign_key: true
  end
end
