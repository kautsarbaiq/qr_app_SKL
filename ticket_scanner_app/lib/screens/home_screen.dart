import 'package:flutter/material.dart';
import 'qr_scanner_screen.dart'; // Pastikan file ini ada di folder yang sama
import 'screens/profile_screen.dart'; // Pastikan file ini ada di folder yang sama

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Data dummy untuk daftar tiket
  List<Map<String, dynamic>> tickets = [
    {'id': '1', 'title': 'Konser Tulus', 'isRedeemed': false},
    {'id': '2', 'title': 'Tiket Bioskop', 'isRedeemed': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Tickets",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfileScreen()),
            ),
          ),
        ],
      ),
      body: tickets.isEmpty
          ? const Center(child: Text("Belum ada tiket."))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: tickets.length,
              itemBuilder: (context, index) {
                final item = tickets[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    leading: Icon(
                      item['isRedeemed']
                          ? Icons.check_circle
                          : Icons.confirmation_number,
                      color: item['isRedeemed'] ? Colors.green : Colors.orange,
                    ),
                    title: Text(
                      item['title'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      item['isRedeemed'] ? "Redeemed" : "Ready to use",
                    ),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete_outline,
                        color: Colors.redAccent,
                      ),
                      onPressed: () {
                        setState(() {
                          tickets.removeAt(index);
                        });
                      },
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          // Menunggu hasil (ID Tiket) dari halaman QR Scanner
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const QRScannerScreen()),
          );

          // Jika ada hasil scan, perbarui status tiket di daftar
          if (result != null) {
            setState(() {
              int index = tickets.indexWhere((t) => t['id'] == result);

              if (index != -1) {
                if (tickets[index]['isRedeemed']) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Tiket sudah pernah digunakan!"),
                    ),
                  );
                } else {
                  tickets[index]['isRedeemed'] =
                      true; // Ubah status jadi terpakai
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Berhasil redeem: ${tickets[index]['title']}",
                      ),
                    ),
                  );
                }
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Tiket tidak valid atau tidak ditemukan!"),
                  ),
                );
              }
            });
          }
        },
        label: const Text("Scan QR"),
        icon: const Icon(Icons.qr_code_scanner),
      ),
    );
  }
}
