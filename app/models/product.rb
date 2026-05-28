class Product < ApplicationRecord
  self.primary_key = :sku

  belongs_to :warehouse
  has_many :product_logs, dependent: :nullify, foreign_key: 'product_sku', primary_key: 'sku'

  enum :status, { active: 0, inactive: 1, archived: 2 }

  validates :sku, presence: true, uniqueness: true, length: { maximum: 50 }
  validates :name, presence: true, length: { maximum: 255 }
  validates :category, presence: true
  validates :quantity, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :location, format: { with: /\A\d+\/\d+\/\d+\z/, message: "must be in format zone/rack/spot" }, allow_blank: true
  validates :unit_of_measure, presence: true
  validate :location_exists_in_warehouse, if: -> { location.present? }

  private

  def location_exists_in_warehouse
    zone, rack, _spot = location.split("/").map(&:to_i)

    if warehouse.zones_count.positive? && zone > warehouse.zones_count
      errors.add(:location, "зона #{zone} не существует. Допустимые зоны: 1–#{warehouse.zones_count}")
    end

    if warehouse.racks_count.positive? && rack > warehouse.racks_count
      errors.add(:location, "стеллаж #{rack} не существует. Допустимые стеллажи: 1–#{warehouse.racks_count}")
    end
  end
end
