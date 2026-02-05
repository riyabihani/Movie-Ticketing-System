class CreateScreens < ActiveRecord::Migration[8.0]
  def change
    create_table :screens do |t|
      t.string :name
      t.string :location

      t.timestamps
    end
  end
end
