class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      # Nombre del producto (ej: 'Toña 350ml')
      t.string :name
      # Descripción para mostrar al cliente
      t.text :description
      # Precio de venta al público
      t.decimal :price, precision: 10, scale: 2
      # Categoría a la que pertenece el producto
      t.references :category, null: false, foreign_key: true
      # Controla si el producto se muestra o no
      t.boolean :active, default: true

      # Fechas de creación y actualización automáticas
      t.timestamps
    end
  end
end
