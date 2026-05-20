class LogsController < ApplicationController
  before_action :require_admin!

  def index
    @logs = ProductLog.includes(:warehouse, :user, :product).recent
    @logs = @logs.by_warehouse(params[:warehouse_id])
    @logs = @logs.by_action(params[:action_type])

    respond_to do |format|
      format.html
      format.csv { send_data logs_to_csv, filename: "logs-#{Date.current}.csv" }
    end
  end

  private

  def logs_to_csv
    require "csv"
    CSV.generate(headers: true) do |csv|
      csv << ["Время", "Склад", "Действие", "Артикул", "Название товара", "Пользователь", "Детали"]
      @logs.each do |log|
        csv << [
          log.created_at.strftime("%d.%m.%Y %H:%M:%S"),
          log.warehouse&.name,
          log.action,
          log.sku,
          log.product&.name,
          log.user&.email,
          log.details
        ]
      end
    end
  end
end
