class CreateProductLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :product_logs do |t|
      t.string :product_sku
      t.bigint :warehouse_id, null: false
      t.bigint :user_id, null: false
      t.string :sku
      t.string :action, null: false
      t.text :details
      t.timestamps
    end

    add_foreign_key :product_logs, :products, column: :product_sku, primary_key: :sku
    add_foreign_key :product_logs, :warehouses
    add_foreign_key :product_logs, :users

    add_index :product_logs, :product_sku
    add_index :product_logs, :warehouse_id
    add_index :product_logs, :user_id
    add_index :product_logs, :action
    add_index :product_logs, :created_at
  end
end
