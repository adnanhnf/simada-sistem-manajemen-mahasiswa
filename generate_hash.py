"""
generate_hash.py
Jalankan sekali untuk mendapatkan hash password admin.
Lalu salin hash ke query INSERT di database.sql jika ingin ganti password.

Usage:
    python generate_hash.py
"""
import bcrypt

password = "admin123"           # ← ganti sesuai keinginan
hashed   = bcrypt.hashpw(password.encode(), bcrypt.gensalt(rounds=12))
print("Hash untuk dimasukkan ke kolom password di tabel users:")
print(hashed.decode())
