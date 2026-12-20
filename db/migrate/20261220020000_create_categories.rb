class CreateCategories < ActiveRecord::Migration[8.1]
  def change
    create_table :categories do |t|
      # Nombre de la categoría (ej: 'Cerveza')
      t.string :name
      # Descripción detallada de la categoría
      t.text :description
      # URL o nombre del archivo de imagen representativa
      t.string :image

      # Fechas de creación y actualización automáticas
      t.timestamps
    end
  end
end
