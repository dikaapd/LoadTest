# Load Test API Belajar Bareng dengan Apache JMeter

Project load test untuk API **https://belajar-bareng.onrender.com** menggunakan Apache JMeter 5.6.x.
Skenario: login (POST) untuk mengambil token, lalu token dipakai pada request Get User (GET).

## Skenario Pengujian

| Item | Nilai |
|---|---|
| Virtual User (VU) | 10 |
| Ramp-up | 50 detik (VU naik bertahap, 1 VU tiap ±5 detik, sampai 10 VU aktif) |
| GET per VU | 5 request (loop count = 5) |
| Total GET | 10 x 5 = 50 request |
| Login | 1x per VU (Once Only Controller) -> total 10 request POST |

### Alur
1. `[POST] /api/login`, body JSON `{"email": "...", "password": "..."}`.
2. **JSON Extractor** mengambil token dari response (`$..token`) ke variabel `${token}`.
3. `[GET] /api/users` dengan header `Authorization: Bearer ${token}`, diulang 5x per VU.

### Validasi
- **Response Assertion - HTTP Status Code = 200** pada POST Login dan GET Get User.

## Struktur Repo

```
.
├── BelajarBareng-LoadTest.jmx   # Test plan JMeter
├── run-test.sh / run-test.bat   # Skrip run + generate report
├── report/                      # HTML Dashboard Report hasil run
└── README.md
```

## Prasyarat
- Java 8+ dan Apache JMeter 5.6.x (`jmeter` ada di PATH)
- Akun yang valid di API Belajar Bareng

## Cara Menjalankan

Kredensial tidak ditulis di file .jmx, tapi diberikan lewat parameter:

```bash
# Linux/Mac
./run-test.sh email@kamu.com passwordkamu

# Windows
run-test.bat email@kamu.com passwordkamu

# atau manual
jmeter -n -t BelajarBareng-LoadTest.jmx -Jemail=email@kamu.com -Jpassword=passwordkamu -l results.jtl -e -o report
```

Buka `report/index.html` di browser untuk melihat dashboard (APDEX, response time, throughput, error, dll).
Untuk mengubah beban, edit Thread Group (Number of Threads, Ramp-up, Loop Count) di JMeter GUI.

## Catatan
- Server di Render (free tier) bisa *cold start*, jadi request pertama mungkin lambat. Jalankan sekali dulu untuk "membangunkan" server.
- Jika field body login atau path JSON token di API berbeda, sesuaikan sampler `[POST] Login` dan `Extract Token`.
