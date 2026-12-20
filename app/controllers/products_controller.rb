class ProductsController < ApplicationController
  before_action :set_product, only: [:show, :edit, :update, :destroy]

  # Lista todos los productos
  def index
    @products = Product.includes(:category).order(:name)
  end

  # Muestra el detalle de un producto
  def show
  end

  # Formulario de nuevo producto
  def new
    @product = Product.new
  end

  # Guarda un nuevo producto (incluye la imagen subida)
  def create
    @product = Product.new(product_params)

    if @product.save
      redirect_to products_path, notice: t("products.create")
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Formulario de edición
  def edit
  end

  # Actualiza un producto existente
  def update
    if @product.update(product_params)
      redirect_to products_path, notice: t("products.update")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Elimina un producto
  def destroy
    @product.destroy
    redirect_to products_path, notice: t("products.destroy")
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  # Solo permite los parámetros esperados del formulario
  def product_params
    params.require(:product).permit(:name, :description, :price, :category_id, :active, :image)
  end
end
