import pytesseract
from PIL import Image, ImageEnhance, ImageFilter

# Configura la ruta a tesseract.exe si es necesario
pytesseract.pytesseract.tesseract_cmd = r'C:\Program Files\Tesseract-OCR\tesseract.exe'

# Ruta de la imagen a procesar
image_path = r'C:\E14.jpg'  # Cambia por tu imagen

# Abre la imagen
img = Image.open(image_path)

# --- PREPROCESAMIENTO ---
# Convertir a escala de grises
img = img.convert('L')

# Aumentar el contraste
img = ImageEnhance.Contrast(img).enhance(2)

# Aplicar filtro de nitidez
img = img.filter(ImageFilter.SHARPEN)

# Binarizar (umbral)
threshold = 140
img = img.point(lambda x: 0 if x < threshold else 255, '1')

# Puedes guardar la imagen preprocesada para revisar el resultado
# img.save(r'C:\E14_preprocesada.jpg')

# Realiza OCR
custom_config = r'--oem 3 --psm 6'
texto = pytesseract.image_to_string(img, lang='spa', config=custom_config)

print("Texto extraído de la imagen:")
print(texto)