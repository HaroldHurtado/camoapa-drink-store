require 'base64'

# Datos de ejemplo: categorías y productos en español
# Los símbolos (claves) están en inglés; los valores visibles en español

# Categorías: se crean solo si no existen (idempotente)
categories = [
  { name: 'Cerveza',  description: 'Bebida alcohólica obtenida de la fermentación de granos', image: 'cerveza.png' },
  { name: 'Vino',     description: 'Bebida alcohólica obtenida de la fermentación de uvas',  image: 'vino.png' },
  { name: 'Licor',    description: 'Bebida destilada con alto contenido de alcohol',          image: 'licor.png' },
  { name: 'Refresco', description: 'Bebida no alcohólica con gas',                           image: 'refresco.png' },
  { name: 'Agua',     description: 'Bebida natural esencial para la hidratación',            image: 'agua.png' }
].map do |attrs|
  Category.find_or_create_by!(name: attrs[:name]) do |category|
    category.description = attrs[:description]
    category.image = attrs[:image]
  end
end

# Nombres de ejemplo por categoría
product_samples = {
  'Cerveza'  => ['Toña', 'Presidente', 'Victoria', 'Joya', 'Caballo Blanco'],
  'Vino'     => ['Vino Tinto Reserva', 'Vino Blanco Chardonnay', 'Vino Rosado', 'Vino Espumoso'],
  'Licor'    => ['Ron Flor de Caña', 'Vodka Premium', 'Whisky Etiqueta Negra', 'Tequila Reposado'],
  'Refresco' => ['Coca-Cola', 'Fanta Naranja', 'Sprite', 'Maltus'],
  'Agua'     => ['Agua Cristal', 'Agua Mineral', 'Agua de Coco', 'Agua Purificada']
}

# Imagen de prueba (PNG 1x1) para los productos del seed
placeholder_png = Base64.decode64(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg=='
)

# Productos: solo se siembran si aún no hay ninguno
if Product.none?
  categories.each do |category|
    names = product_samples.fetch(category.name, ['Producto de ejemplo'])

    # Entre 4 y 10 productos aleatorios por categoría
    rand(4..10).times do |i|
      base_name = names[i % names.length]
      # Sufijo numérico si se repite un nombre base
      product_name = i >= names.length ? "#{base_name} #{i + 1}" : base_name

      product = category.products.build(
        name: product_name,
        description: "#{product_name} - bebida de la categoría #{category.name}.",
        price: rand(20.0..300.0).round(2),
        active: true
      )

      # Adjunta la imagen de prueba ANTES de guardar (la validación la exige)
      product.image.attach(
        io: StringIO.new(placeholder_png),
        filename: "#{product_name.parameterize}.png",
        content_type: 'image/png'
      )

      product.save!
    end
  end
end

# Usuario administrador para Devise (usado en pruebas)
# Siempre establecemos la contraseña, aún si el usuario ya existe
user = User.find_or_create_by(email: 'admin@test.com')
user.password = 'password'
user.password_confirmation = 'password'
user.save!
