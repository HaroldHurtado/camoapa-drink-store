class Product < ApplicationRecord
  # Cada producto pertenece a una categoría
  belongs_to :category

  # Carga de imagen del producto (Active Storage)
  has_one_attached :image

  # Formatos de imagen permitidos
  ALLOWED_CONTENT_TYPES = ["image/png", "image/jpeg", "image/webp"].freeze
  MAX_IMAGE_SIZE = 5.megabytes

  # Validación: el nombre es obligatorio
  validates :name, presence: true
  # Validación: el precio es obligatorio y no puede ser negativo
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }

  # Validación: la imagen es obligatoria
  validate :image_presence
  # Validación: formato y tamaño de la imagen
  validate :image_format_and_size

  private

  def image_presence
    errors.add(:image, :blank) unless image.attached?
  end

  def image_format_and_size
    return unless image.attached?

    unless ALLOWED_CONTENT_TYPES.include?(image.blob.content_type)
      errors.add(:image, "debe ser PNG, JPG o WEBP")
    end

    if image.blob.byte_size > MAX_IMAGE_SIZE
      errors.add(:image, "no debe superar 5 MB")
    end
  end
end
