import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> workshops = const [
    {
      "judul": "Flutter Dasar",
      "tanggal": "10 Mei 2026",
      "lokasi": "Lab A",
      "kuota": "30"
    },
    {
      "judul": "UI/UX Mobile",
      "tanggal": "12 Mei 2026",
      "lokasi": "Seminar Room",
      "kuota": "25"
    },
    {
      "judul": "Backend Node.js",
      "tanggal": "15 Mei 2026",
      "lokasi": "Lab B",
      "kuota": "20"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final colors = [
      [Color(0xff667eea), Color(0xff764ba2)],
      [Color(0xfff093fb), Color(0xfff5576c)],
      [Color(0xff43e97b), Color(0xff38f9d7)],
    ];

    return Scaffold(
      backgroundColor: const Color(0xffEEF1F7),
      body: SafeArea(
        child: Column(
          children: [
            // 🔥 HEADER
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xff4A00E0), Color(0xff8E2DE2)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Workshop Kampus",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // 🔍 SEARCH
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        icon: Icon(Icons.search),
                        hintText: "Cari workshop...",
                        border: InputBorder.none,
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 🔽 LIST
            Expanded(
              child: ListView.builder(
                itemCount: workshops.length,
                itemBuilder: (context, index) {
                  final data = workshops[index];

                  return Padding(
                    padding: const EdgeInsets.all(12),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: colors[index % colors.length],
                        ),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 12,
                            offset: Offset(0, 5),
                          )
                        ],
                      ),
                      child: Container(
                        margin: const EdgeInsets.all(3),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 🔥 TITLE + ICON
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.deepPurple.shade50,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(Icons.school,
                                      color: Colors.deepPurple),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    data["judul"]!,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 12),

                            Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 16),
                                const SizedBox(width: 6),
                                Text(data["tanggal"]!),
                              ],
                            ),

                            const SizedBox(height: 6),

                            Row(
                              children: [
                                const Icon(Icons.location_on, size: 16),
                                const SizedBox(width: 6),
                                Text(data["lokasi"]!),
                              ],
                            ),

                            const SizedBox(height: 10),

                            // 🔥 KUOTA
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.deepPurple,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "Sisa ${data["kuota"]} slot",
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // 🔥 BUTTON (SUDAH FIX)
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.deepPurple,
                                  foregroundColor:
                                      Colors.white, // 🔥 FIX DI SINI
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          "Kamu daftar ${data["judul"]} 🎉"),
                                    ),
                                  );
                                },
                                child: const Text(
                                  "Daftar Sekarang",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}