import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart'; // Pastikan package ini sudah ada di pubspec.yaml

class QRScannerScreen extends StatelessWidget {
  const QRScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Ticket"),
      ),
      body: MobileScanner(
        // Fungsi ini akan berjalan otomatis saat kamera mendeteksi kode QR
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          
          // Memastikan ada kode yang terdeteksi
          if (barcodes.isNotEmpty) {
            final String code = barcodes.first.rawValue ?? "Unknown";
            
            // FIX: Mengirimkan data 'code' kembali ke halaman sebelumnya (HomeScreen).
            // Ini akan menutup kamera secara otomatis setelah berhasil scan.
            Navigator.pop(context, code);
          }
        },
      ),
    );
  }
}