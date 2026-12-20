class Category < ApplicationRecord
  # Una categoría puede tener muchos productos
  # Al eliminar la categoría se eliminan sus productos
  has_many :products, dependent: :destroy

  # Validación: el nombre es obligatorio y debe ser único en la base de datos
  validates :name, presence: true, uniqueness: true
  # Validación: la descripción no puede estar vacía
  validates :description, presence: true
  # Validación: la imagen es obligatoria para identificar la categoría visualmente
  validates :image, presence: true
end
