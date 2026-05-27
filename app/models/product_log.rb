class ProductLog < ApplicationRecord
  belongs_to :product, optional: true, foreign_key: 'product_sku', primary_key: 'sku'
  belongs_to :warehouse
  belongs_to :user

  validates :action, presence: true, inclusion: { in: %w[create update destroy write_off add_stock] }
  validates :warehouse, presence: true
  validates :user, presence: true

  scope :by_warehouse, ->(warehouse_id) { where(warehouse_id: warehouse_id) if warehouse_id.present? }
  scope :by_action, ->(action) { where(action: action) if action.present? }
  scope :recent, -> { order(created_at: :desc) }
end
