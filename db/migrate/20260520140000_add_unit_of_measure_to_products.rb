class AddUnitOfMeasureToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :unit_of_measure, :string, default: "шт", null: false
  end
end
