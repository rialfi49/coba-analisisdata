# Menggunakan base image Python versi 3.8 dengan varian Alpine Linux yang sangat ringan
FROM python:3.8-alpine

# Menyalin seluruh file dan folder dari komputer lokal ke dalam folder /app di dalam container
COPY . /app

# Menentukan folder /app sebagai direktori kerja utama untuk perintah-perintah selanjutnya
WORKDIR /app

# Menjalankan perintah pip untuk menginstall library Flask ke dalam image
RUN pip3 install flask

# Mengubah izin akses file app.py agar bisa dieksekusi (executable)
RUN chmod +x /app/app.py

# Perintah utama yang akan dijalankan otomatis saat container dinyalakan (menjalankan aplikasi)
CMD ["python3", "app.py"]