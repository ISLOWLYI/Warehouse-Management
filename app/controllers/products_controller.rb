class ProductsController < ApplicationController
  before_action :set_warehouse
  before_action :set_product, only: [:show, :edit, :update, :destroy]
  before_action :require_admin!, only: [:new, :create, :edit, :update, :destroy]
  skip_before_action :require_admin!, only: [:index, :show]

  def index
    @products = @warehouse.products

    if params[:category].present?
      @products = @products.where(category: params[:category])
    end

    if params[:status].present?
      @products = @products.where(status: params[:status])
    end

    case params[:sort]
    when "name_asc"
      @products = @products.order(name: :asc)
    when "name_desc"
      @products = @products.order(name: :desc)
    when "quantity_asc"
      @products = @products.order(quantity: :asc)
    when "quantity_desc"
      @products = @products.order(quantity: :desc)
    when "updated_at_asc"
      @products = @products.order(updated_at: :asc)
    else
      @products = @products.order(updated_at: :desc)
    end

    @total_count = @products.count
    @total_quantity = @products.sum(:quantity)
  end

  def show
  end

  def new
    @product = @warehouse.products.new
  end

  def create
    @product = @warehouse.products.new(product_params)
    if @product.save
      log_action(:create, @product)
      flash[:notice] = "Товар успешно создан."
      redirect_to warehouse_product_path(@warehouse, @product)
    else
      flash.now[:alert] = "Ошибка при создании товара."
      render :new, status: :unprocessable_content
    end
  end

  def edit
  end

  def update
    old_attrs = @product.attributes.slice("sku", "name", "category", "quantity", "unit_of_measure", "location", "status")
    if @product.update(product_params)
      log_action(:update, @product, "Изменено с #{old_attrs} на #{@product.attributes.slice('sku', 'name', 'category', 'quantity', 'unit_of_measure', 'location', 'status')}")
      flash[:notice] = "Товар успешно обновлен."
      redirect_to warehouse_product_path(@warehouse, @product)
    else
      flash.now[:alert] = "Ошибка при обновлении товара."
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    log_action(:destroy, @product, "Удален товар #{@product.name}")
    @product.destroy
    flash[:notice] = "Товар удален."
    redirect_to warehouse_products_path(@warehouse)
  end

  private

  def set_warehouse
    @warehouse = Warehouse.find(params[:warehouse_id])
    unless @warehouse.users.include?(current_user)
      flash[:alert] = "У вас нет доступа к этому складу."
      redirect_to warehouses_path
    end
  end

  def set_product
    @product = @warehouse.products.find(params[:id])
  end

  def product_params
    params.require(:product).permit(:sku, :name, :category, :quantity, :unit_of_measure, :location, :status)
  end

  def log_action(action, product, details = nil)
    ProductLog.create!(
      product_sku: product.sku,
      warehouse: @warehouse,
      user: current_user,
      sku: product.sku,
      action: action.to_s,
      details: details
    )
  end
end