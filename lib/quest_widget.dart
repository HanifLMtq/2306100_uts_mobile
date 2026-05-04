// quest_widget.dart
import 'package:flutter/material.dart';

// Model Data untuk Quest
class Quest {
  final String id; // ID unik untuk identifikasi quest[cite: 6, 7]
  final String title;
  final String description;
  final String reward;
  final String rank; // Tingkat kesulitan quest
  final String imageUrl;
  bool isTaken;      // Status apakah quest sudah diambil

  Quest({
    required this.id, 
    required this.title, 
    required this.description, 
    required this.reward,
    required this.rank,
    required this.imageUrl,
    this.isTaken = false, // Default: belum diambil[cite: 7]
  });
}

class QuestWidget extends StatelessWidget {
  final Quest quest;
  final VoidCallback onTap; // Parameter untuk menangani klik dari luar

  const QuestWidget({
    super.key, 
    required this.quest, 
    required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        onTap: onTap, // Menjalankan navigasi ke halaman detail
        
        // 5. Icon indikator status quest[cite: 7]
        leading: CircleAvatar(
          backgroundColor: quest.isTaken ? Colors.green : Colors.grey[300],
          child: Icon(
            // 8. Berubah dari bulat ke checklist saat diambil[cite: 7]
            quest.isTaken ? Icons.check : Icons.radio_button_unchecked,
            color: quest.isTaken ? Colors.white : Colors.grey,
          ),
        ),
        
        // 5. Menampilkan Title[cite: 7]
        title: Text(
          quest.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        
        // 5. Menampilkan Rank dan Reward[cite: 7]
        subtitle: Text(
          "Rank: ${quest.rank} | Reward: ${quest.reward}",
          style: const TextStyle(fontSize: 13),
        ),
        
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}