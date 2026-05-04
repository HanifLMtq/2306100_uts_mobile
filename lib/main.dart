import 'package:flutter/material.dart';
import 'package:p4_2306100/quest_widget.dart'; 
import 'package:p4_2306100/widget/chip_widget.dart';
import 'package:p4_2306100/widget/header_widget.dart';
import 'package:p4_2306100/pages/login_page.dart';
import 'package:p4_2306100/pages/detail_quest.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inisialisasi daftar quest awal
    final List<Quest> initialQuests = [
      Quest(
        id: "1",
        title: "Ekspedisi Hutan Terlarang", 
        description: "Selidiki aktivitas mencurigakan di wilayah perbatasan utara untuk mengungkap misteri kuno.", 
        reward: "300 Gold",
        rank: "A",
        imageUrl: "https://picsum.photos/id/62/2000/1333",
        isTaken: false,
      ),
      Quest(
        id: "2",
        title: "Patroli Perbatasan", 
        description: "Amankan wilayah pemukiman dari serangan monster liar yang meresahkan warga.", 
        reward: "500 XP",
        rank: "B",
        imageUrl: "https://picsum.photos/id/227/1024/683",
        isTaken: false,
      ),
      Quest(
        id: "3",
        title: "Mencari Kitab Suci", 
        description: "Pergi ke wilayah bagian Barat untuk mendapat Pencerahan dan ilmu pengetahuan baru.", 
        reward: "Legendary Books",
        rank: "A",
        imageUrl: "https://picsum.photos/id/367/4928/3264",
        isTaken: false,
      ),
      Quest(
      id: "4",
      title: "Penyusupan Benteng Gelap", 
      description: "Ambil dokumen rahasia dari dalam benteng musuh tanpa terdeteksi oleh penjaga.", 
      reward: "1000 Gold",
      rank: "S",
      imageUrl: "https://picsum.photos/id/819/3264/3264",
      isTaken: false,
    ),
    Quest(
      id: "5",
      title: "Membasmi Naga Api", 
      description: "Kalahkan Naga Api yang bersarang di puncak gunung berapi sebelum ia menghanguskan desa.", 
      reward: "Dragon Slayer Title",
      rank: "SSS",
      imageUrl: "https://picsum.photos/id/548/5000/3333",
      isTaken: false,
    ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Sunda Empire RPG",
      // Memulai dari halaman Register
      initialRoute: '/Login', 
      onGenerateRoute: (data) {
        if (data.name == "/") {
          if (data.arguments == null || data.arguments is! Map) {
            return MaterialPageRoute(builder: (context) => const LoginPage());
          }
          final args = Map<String, dynamic>.from(data.arguments as Map);
          return MaterialPageRoute(
            builder: (context) => HomePage(userData: args, quests: initialQuests),
          );
        }
        if (data.name == "/Login") {
          return MaterialPageRoute(builder: (context) => const LoginPage());
        }
        return null;
      },
    );
  }
}

class HomePage extends StatefulWidget {
  final Map<String, dynamic> userData;
  final List<Quest> quests;

  const HomePage({
    super.key,
    required this.quests, 
    required this.userData,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Salinan list quest untuk mengelola perubahan status[cite: 6]
  late List<Quest> localQuests;

  @override
  void initState() {
    super.initState();
    // Gunakan List.from untuk menghindari error referensi pada Widget Tree
    localQuests = List.from(widget.quests);
  }

  // Fungsi untuk mengubah status quest menjadi diambil (Checklist)[cite: 6, 8]
  void _takeQuest(String id) {
    setState(() {
      final index = localQuests.indexWhere((q) => q.id == id);
      if (index != -1) {
        localQuests[index].isTaken = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Data dari Register page[cite: 6, 9]
    final String name = widget.userData["name"] ?? "Warrior";
    final int level = widget.userData["level"] ?? 1;
    final String rank = widget.userData["rank"] ?? "E";
    final String job = widget.userData["job"] ?? "Novice"; 

    return Scaffold(
      appBar: AppBar(
        title: const Text("SUNDA EMPIRE", style: TextStyle(fontWeight: FontWeight.bold, color: Color.fromARGB(255, 20, 34, 28))),
        backgroundColor: const Color.fromARGB(255, 0, 158, 3),
        elevation: 0,
      ),
      body: Container(
        // Memberikan warna latar belakang gradient agar tidak polos
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green, // Hijau sangat tipis di atas
              Colors.white,                  // Putih di tengah
              const Color(0xFF055F9F), // Biru sangat tipis di bawah[cite: 11, 13]
            ],
          ),
        ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header menggunakan data Job dari Register page[cite: 11]
            HeaderWidget(
              name: name, 
              role: job, 
              level: level,
              rank: rank
            ),
            
            const SizedBox(height: 16),
            
            const Row(
              children: [
                ChipWidget(label: "HP: 5000"),
                SizedBox(width: 8),
                ChipWidget(label: "XP: 300"),
                SizedBox(width: 8),
                ChipWidget(label: "GOLD: 800"),
              ],
            ),
            
            const SizedBox(height: 28),
            const Text(
              "DAFTAR QUEST AKTIF", 
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.2)
            ),
            const SizedBox(height: 12),
            
            // List Quest
            Column(
              children: localQuests.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: QuestWidget(
                  key: ValueKey(item.id), // Key unik untuk mencegah error merah
                  quest: item,
                  onTap: () {
                    // Navigasi ke Detail Quest[cite: 8]
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailQuestPage(
                          quest: item, 
                          onConfirm: _takeQuest,
                          ),
                        ),
                      );
                    },
                  ),
                )).toList(),
              ),
            ],
          ),
        ),
      )
    );
  }
}