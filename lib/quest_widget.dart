import 'package:flutter/material.dart';

class QuestWidget extends StatelessWidget {
  // Deklarasi variabel untuk menampung data dari luar
  final String title;
  final String reward;

  // Masukkan ke dalam constructor agar wajib diisi saat dipanggil
  const QuestWidget({super.key, required this.title, required this.reward});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Quest: $title Clicked!")));
      },

      child: Container(
        // Menggunakan Container biasa agar lebih mudah diatur margin-nya
        margin: const EdgeInsets.only(bottom: 10), // Memberi jarak antar kartu
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white, // Diubah ke putih agar sesuai gambar
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: Colors.black.withAlpha(15),
          ), // Menyesuaikan border
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(8),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),

        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.blue.withAlpha(
                  20,
                ), // Ikon background biru sesuai gambar
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.check_circle_outline,
                color: Colors.blue,
              ), // Ikon checklist
            ),

            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "Reward : $reward",
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),

            // Tambahan ikon panah di ujung kanan agar persis seperti gambar
            Icon(Icons.chevron_right, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}
