import os
from PIL import Image

# Ruta de la carpeta con las imágenes
folder_path = r'C:\xampp\htdocs\SANIMAX'

# Recorrer todos los archivos en la carpeta
for filename in os.listdir(folder_path):
    if filename.lower().endswith('.jpg'):
        file_path = os.path.join(folder_path, filename)
        file_size_kb = os.path.getsize(file_path) / 1024  # Convertir a KB

        # Si el archivo pesa más de 1 MB (1024 KB), reducir su tamaño
        if file_size_kb > 1024:
            print(f'Procesando: {filename} ({int(file_size_kb)} KB)')
            img = Image.open(file_path)

            # Ajustar calidad hasta que esté por debajo de 900 KB
            quality = 85
            while True:
                temp_path = os.path.join(folder_path, f'temp_{filename}')
                img.save(temp_path, 'JPEG', quality=quality)
                temp_size_kb = os.path.getsize(temp_path) / 1024
                if temp_size_kb <= 900 or quality <= 10:
                    break
                quality -= 5

            # Reemplazar la imagen original con la comprimida
            os.replace(temp_path, file_path)
            print(f'✅ {filename} comprimida a {int(temp_size_kb)} KB con calidad {quality}.')

