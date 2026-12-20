# Datos de ejemplo: categorías en español
# Los símbolos (claves) están en inglés; los valores visibles en español
Category.create!([
  # nombre: texto en español | descripción: texto en español | imagen: nombre de archivo
  { name: 'Cerveza',  description: 'Bebida alcohólica obtenida de la fermentación de granos', image: 'cerveza.png' },
  { name: 'Vino',     description: 'Bebida alcohólica obtenida de la fermentación de uvas',  image: 'vino.png' },
  { name: 'Licor',    description: 'Bebida destilada con alto contenido de alcohol',          image: 'licor.png' },
  { name: 'Refresco', description: 'Bebida no alcohólica con gas',                           image: 'refresco.png' },
  { name: 'Agua',     description: 'Bebida natural esencial para la hidratación',            image: 'agua.png' }
])
