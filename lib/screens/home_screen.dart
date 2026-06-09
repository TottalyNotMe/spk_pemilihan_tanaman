import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black, size: 30),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black, size: 30),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Selamat datang!",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 5),
            const Text(
              "SPK Pemilihan\nTanaman Terbaik",
              style: TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF1E5631), height: 1.2),
            ),
            const SizedBox(height: 5),
            const Text(
              "Menggunakan Metode TOPSIS",
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 20),

            // Placeholder pengganti Banner Image
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.landscape, size: 50, color: Colors.green.shade700),
                  const SizedBox(height: 10),
                  Text(
                    "[ Tempat Gambar Pemandangan ]",
                    style: TextStyle(color: Colors.green.shade700, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Grid Menu
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 1.3,
              children: [
                _buildMenuCard("Data Kriteria", Icons.checklist, Colors.green),
                _buildMenuCard("Data Alternatif", Icons.eco, Colors.green.shade700),
                _buildMenuCard("Input Nilai", Icons.grid_view, Colors.blue),
                _buildMenuCard("Proses TOPSIS", Icons.account_tree, Colors.deepPurple),
                _buildMenuCard("Hasil Ranking", Icons.emoji_events, Colors.amber),
                _buildMenuCard("Laporan", Icons.description, Colors.teal),
              ],
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green.shade800,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Kriteria'),
          BottomNavigationBarItem(icon: Icon(Icons.eco_outlined), label: 'Alternatif'),
          BottomNavigationBarItem(icon: Icon(Icons.water_drop_outlined), label: 'Proses'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Hasil'),
        ],
      ),
    );
  }

  // Widget custom untuk membuat kotak menu
  Widget _buildMenuCard(String title, IconData icon, Color iconColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}