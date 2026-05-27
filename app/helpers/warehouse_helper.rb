module WarehouseHelper
  def admin_in_warehouse?(warehouse = nil)
    return true if current_user.admin?
    return false unless warehouse

    warehouse.warehouse_users.exists?(user: current_user, role: :admin, active: true)
  end
end
