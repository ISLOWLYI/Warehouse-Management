class CreateProductLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :product_logs do |t|
      t.references :product, null: true, foreign_key: true
      t.references :warehouse, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :sku
      t.string :action, null: false
      t.text :details
      t.timestamps
    end

    add_index :product_logs, :action
    add_index :product_logs, :created_at
  end
end
