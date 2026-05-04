import 'package:flutter/material.dart';
import 'package:p4_2306100/quest_widget.dart'; //

class DetailQuestPage extends StatelessWidget {
  final Quest quest;
  final Function(String) onConfirm;

  const DetailQuestPage({
    super.key, 
    required this.quest, 
    required this.onConfirm
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar disesuaikan dengan tema SUNDA EMPIRE (Hijau)
      appBar: AppBar(
        title: const Text(
          "Detail Quest", 
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)
        ), 
        backgroundColor: Colors.green, // Senada dengan HomePage
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        color: Colors.white, 
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Gambar Quest dengan bingkai hijau tipis
            Container(
              width: double.infinity,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.withAlpha(50), width: 2),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  quest.imageUrl, 
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                      const Center(child: Icon(Icons.image, size: 50, color: Colors.grey)),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 2. Title Section (Background Hijau Transparan)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.green.withAlpha(30),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                quest.title, //
                style: const TextStyle(
                  fontWeight: FontWeight.bold, 
                  fontSize: 22, 
                  color: Colors.green
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 3. Info Box (Deskripsi & Reward dengan Icon Hadiah)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.description, size: 20, color: Colors.green),
                      SizedBox(width: 8),
                      Text(
                        "Deskripsi Quest",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    quest.description, //
                    style: const TextStyle(color: Colors.black87, fontSize: 15, height: 1.5),
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.card_giftcard, size: 24, color: Colors.orange), // Icon Hadiah[cite: 8]
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Hadiah",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          Text(
                            quest.reward, //[cite: 8]
                            style: const TextStyle(
                              fontSize: 18, 
                              fontWeight: FontWeight.bold, 
                              color: Colors.orange
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Spacer(),

            // 4. Tombol Ambil Quest (Hijau senada dengan tema)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: quest.isTaken ? Colors.grey : Colors.green, //[cite: 8]
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                ),
                onPressed: quest.isTaken ? null : () {
                  onConfirm(quest.id); //[cite: 8]
                  Navigator.pop(context);
                },
                child: Text(
                  quest.isTaken ? "QUEST TELAH DIAMBIL" : "AMBIL QUEST", //[cite: 8]
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}