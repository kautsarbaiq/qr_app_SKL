import 'package:flutter/material.dart';
import 'qr_scanner_screen.dart';
// PERBAIKAN: Sesuaikan import dengan folder screens di dalam screens
import 'screens/profile_screen.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> tickets = [
    {'id': '1', 'title': 'Konser Tulus', 'isRedeemed': false},
    {'id': '2', 'title': 'Tiket Bioskop', 'isRedeemed': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tickets", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_outline),
            onPressed: () => Navigator.push(
              context, 
              MaterialPageRoute(builder: (_) => const ProfileScreen())
            ),
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tickets.length,
        itemBuilder: (context, index) {
          final item = tickets[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: Icon(
                item['isRedeemed'] ? Icons.check_circle : Icons.confirmation_number,
                color: item['isRedeemed'] ? Colors.green : Colors.orange,
              ),
              title: Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(item['isRedeemed'] ? "Redeemed" : "Ready to use"),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () => setState(() => tickets.removeAt(index)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context, 
          MaterialPageRoute(builder: (_) => const QRScannerScreen())
        ),
        label: const Text("Scan QR"),
        icon: const Icon(Icons.qr_code_scanner),
      ),
    );
  }
}