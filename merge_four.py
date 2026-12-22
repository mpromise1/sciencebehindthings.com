import fitz  # PyMuPDF

images = [
    "scan_08.jpg",
    "scan_09.jpg",
    "scan_10.jpg",
    "scan_11.jpg",
]
doc = fitz.open()
for img_path in images:
    img = fitz.open(img_path)
    pdf_bytes = img.convert_to_pdf()
    img.close()
    img_pdf = fitz.open("pdf", pdf_bytes)
    doc.insert_pdf(img_pdf)

doc.save("combined_images.pdf")
doc.close()
print("Saved combined_images.pdf!")