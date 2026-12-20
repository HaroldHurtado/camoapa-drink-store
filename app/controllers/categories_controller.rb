class CategoriesController < ApplicationController
  before_action :set_category, only: [:show, :edit, :update, :destroy]

  # Lista todas las categorías
  def index
    @categories = Category.order(:name)
  end

  # Muestra el detalle de una categoría
  def show
  end

  # Formulario de nueva categoría
  def new
    @category = Category.new
  end

  # Guarda una nueva categoría
  def create
    @category = Category.new(category_params)

    if @category.save
      redirect_to categories_path, notice: t("categories.create")
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Formulario de edición
  def edit
  end

  # Actualiza una categoría existente
  def update
    if @category.update(category_params)
      redirect_to categories_path, notice: t("categories.update")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Elimina una categoría
  def destroy
    @category.destroy
    redirect_to categories_path, notice: t("categories.destroy")
  end

  private

  def set_category
    @category = Category.find(params[:id])
  end

  # Solo permite los parámetros esperados del formulario
  def category_params
    params.require(:category).permit(:name, :description, :image)
  end
end
