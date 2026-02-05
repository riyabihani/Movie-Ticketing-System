class RemoveTotalSeatsFromScreens < ActiveRecord::Migration[8.0]
  def change
    remove_column :screens, :total_seats, :integer
  end
end
