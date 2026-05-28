import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Praktikum PAB - Medis',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A2C4E)),
        useMaterial3: true,
      ),
      home: const PhoneFrame(),
    );
  }
}

// ─────────────────────────────────────────────
// PHONE FRAME
// ─────────────────────────────────────────────
class PhoneFrame extends StatelessWidget {
  const PhoneFrame({super.key});

  @override
  Widget build(BuildContext context) {
    const double phoneW = 390;
    const double phoneH = 780;
    const double frameThick = 14;
    const double borderRadius = 48;

    return Scaffold(
      backgroundColor: const Color(0xFFE8EDF2),
      body: Center(
        child: Container(
          width: phoneW + frameThick * 2,
          height: phoneH + frameThick * 2,
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A2E),
            borderRadius: BorderRadius.circular(borderRadius),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.35),
                blurRadius: 40,
                spreadRadius: 4,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(frameThick),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(borderRadius - frameThick),
              child: const SizedBox(
                width: phoneW,
                height: phoneH,
                child: MainScreen(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// DATA MODEL DOKTER
// ─────────────────────────────────────────────
class DoctorData {
  final String image;
  final String name;
  final String specialist;
  final Color color;
  final double rating;
  final int reviewCount;
  final String bio;
  final List<String> jadwal;

  const DoctorData({
    required this.image,
    required this.name,
    required this.specialist,
    required this.color,
    required this.rating,
    required this.reviewCount,
    required this.bio,
    required this.jadwal,
  });
}

// ─────────────────────────────────────────────
// MAIN SCREEN
// ─────────────────────────────────────────────
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  int _selectedDoctorIndex = 0;

  final List<DoctorData> _doctors = const [
    DoctorData(
      image: 'assets/images/dokter1.jpg',
      name: 'dr. Andi Pratama, Sp.JP',
      specialist: 'Kardiologi',
      color: Color(0xFFFFE0E0),
      rating: 4.8,
      reviewCount: 100,
      bio:
          'Dokter spesialis jantung lulusan Universitas Indonesia dengan pengalaman lebih dari 10 tahun.',
      jadwal: ['Senin  08.00 – 12.00'],
    ),
    DoctorData(
      image: 'assets/images/dokter2.jpg',
      name: 'dr. Budi Santoso, Sp.S',
      specialist: 'Neurologi',
      color: Color(0xFFE8E0FF),
      rating: 4.6,
      reviewCount: 98,
      bio:
          'Spesialis saraf berpengalaman di bidang gangguan otak dan sistem saraf pusat. Lulusan terbaik Universitas Gadjah Mada, aktif menangani kasus stroke dan epilepsi.',
      jadwal: ['Selasa  09.00 – 13.00'],
    ),
    DoctorData(
      image: 'assets/images/dokter3.jpg',
      name: 'dr. Citra Dewi, Sp.A',
      specialist: 'Pediatri',
      color: Color(0xFFE0F4FF),
      rating: 4.9,
      reviewCount: 210,
      bio:
          'Dokter anak yang ramah dan berdedikasi tinggi. Berpengalaman menangani tumbuh kembang anak, imunisasi, dan penyakit infeksi pada bayi dan balita selama 8 tahun.',
      jadwal: ['Senin  13.00 – 17.00'],
    ),
    DoctorData(
      image: 'assets/images/dokter4.jpg',
      name: 'dr. Dian Rahayu, Sp.M',
      specialist: 'Mata',
      color: Color(0xFFE0FFE8),
      rating: 4.7,
      reviewCount: 87,
      bio:
          'Spesialis mata dengan keahlian di bidang bedah refraktif dan katarak. Lulusan Universitas Airlangga, telah menangani lebih dari 500 prosedur operasi mata.',
      jadwal: ['Selasa  08.00 – 12.00'],
    ),
    DoctorData(
      image: 'assets/images/dokter5.jpg',
      name: 'dr. Eko Wahyudi, Sp.OT',
      specialist: 'Orthopedi',
      color: Color(0xFFFFF5E0),
      rating: 4.5,
      reviewCount: 63,
      bio:
          'Spesialis tulang dan sendi yang ahli dalam penanganan cedera olahraga dan penggantian sendi. Aktif sebagai dokter tim olahraga nasional selama 5 tahun.',
      jadwal: ['Jumat  09.00 – 12.00'],
    ),
    DoctorData(
      image: 'assets/images/dokter6.jpg',
      name: 'dr. Fitri Lestari, Sp.PD',
      specialist: 'Umum',
      color: Color(0xFFFCE0FF),
      rating: 4.7,
      reviewCount: 175,
      bio:
          'Dokter penyakit dalam yang berpengalaman dalam penanganan diabetes, hipertensi, dan penyakit metabolik. Dikenal sabar dan komunikatif dalam melayani pasien.',
      jadwal: ['Senin  08.00 – 14.00'],
    ),
  ];

  void _goToDoctor(int doctorIndex) {
    setState(() {
      _selectedDoctorIndex = doctorIndex;
      _selectedIndex = 1;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget currentPage;
    switch (_selectedIndex) {
      case 0:
        currentPage = HomeScreen(doctors: _doctors, onDoctorTap: _goToDoctor);
        break;
      case 1:
        currentPage = DoctorScreen(doctor: _doctors[_selectedDoctorIndex]);
        break;
      case 2:
        currentPage = const ProfileScreen();
        break;
      default:
        currentPage = HomeScreen(doctors: _doctors, onDoctorTap: _goToDoctor);
    }

    return Scaffold(
      body: currentPage,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: const Color(0xFF1A2C4E),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white54,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        iconSize: 24,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.local_hospital),
            label: 'Doctor',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN 1 — HOME
// ─────────────────────────────────────────────
class HomeScreen extends StatelessWidget {
  final List<DoctorData> doctors;
  final void Function(int index) onDoctorTap;

  const HomeScreen({
    super.key,
    required this.doctors,
    required this.onDoctorTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PRAKTIKUM PAB',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.white,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A2C4E),
        toolbarHeight: 56,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  'Pilih Dokter',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A2C4E),
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => onDoctorTap(0),
                  child: const Text(
                    'Lihat Detail →',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF1A2C4E),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Ketuk kartu untuk melihat detail dokter',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                itemCount: doctors.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.82,
                ),
                itemBuilder: (context, index) {
                  final doc = doctors[index];
                  return GestureDetector(
                    onTap: () => onDoctorTap(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: doc.color,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.09),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Foto
                          Expanded(
                            flex: 3,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(16),
                              ),
                              child: Image.asset(
                                doc.image,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  color: const Color(0xFFCCDDEE),
                                  child: const Icon(
                                    Icons.person,
                                    size: 60,
                                    color: Color(0xFF1A2C4E),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Info + rating
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 8,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    doc.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 11,
                                      color: Color(0xFF1A2C4E),
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 3),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 6,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF1A2C4E),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Text(
                                          doc.specialist,
                                          style: const TextStyle(
                                            fontSize: 9,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      const Icon(
                                        Icons.star,
                                        size: 11,
                                        color: Color(0xFFFFC107),
                                      ),
                                      Text(
                                        '${doc.rating}',
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF1A2C4E),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN 2 — DOCTOR DETAIL
// Foto, biografi, jadwal, bintang, konsultasi
// ─────────────────────────────────────────────
class DoctorScreen extends StatelessWidget {
  final DoctorData doctor;

  const DoctorScreen({super.key, required this.doctor});

  // Widget bintang rating
  Widget _buildStars(double rating) {
    final int full = rating.floor();
    final bool half = (rating - full) >= 0.5;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        if (i < full)
          return const Icon(Icons.star, size: 18, color: Color(0xFFFFC107));
        if (i == full && half)
          return const Icon(
            Icons.star_half,
            size: 18,
            color: Color(0xFFFFC107),
          );
        return const Icon(
          Icons.star_border,
          size: 18,
          color: Color(0xFFFFC107),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PRAKTIKUM PAB',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.white,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A2C4E),
        toolbarHeight: 56,
      ),
      // SingleChildScrollView agar semua konten bisa di-scroll
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── 1. FOTO DOKTER ──────────────────────────
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 240,
                child: Image.asset(
                  doctor.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 240,
                    color: doctor.color,
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person, size: 100, color: Color(0xFF1A2C4E)),
                        Text(
                          'Foto tidak ditemukan',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── 2. NAMA & SPESIALIS ─────────────────────
            Text(
              doctor.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A2C4E),
              ),
            ),
            const SizedBox(height: 4),
            Container(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A2C4E),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  doctor.specialist,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // ── 3. RATING & BINTANG ─────────────────────
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFBEB),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFFFE082), width: 1),
              ),
              child: Row(
                children: [
                  _buildStars(doctor.rating),
                  const SizedBox(width: 10),
                  Text(
                    '${doctor.rating}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A2C4E),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '(${doctor.reviewCount} ulasan)',
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // ── 4. BIOGRAFI ─────────────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4FA),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 18,
                        color: Color(0xFF1A2C4E),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Biografi',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A2C4E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    doctor.bio,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black87,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // ── 5. JADWAL PRAKTIK ───────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF8FF),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFFBBDEFB), width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 18,
                        color: Color(0xFF1A2C4E),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Jadwal Praktik',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A2C4E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ...doctor.jadwal.map(
                    (j) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 14,
                            color: Color(0xFF1A2C4E),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            j,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── 6. TOMBOL KONSULTASI ────────────────────
            ElevatedButton(
              // SESUDAH
              onPressed: () {
                showDialog(
                  context: context,
                  barrierDismissible: true,
                  builder: (BuildContext ctx) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      contentPadding: const EdgeInsets.all(24),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5E9),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_circle_outline,
                              color: Color(0xFF2E7D32),
                              size: 48,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Konsultasi Dipesan!',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A2C4E),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Konsultasi dengan ${doctor.name} berhasil dipesan.',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () => Navigator.of(ctx).pop(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1A2C4E),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                              ),
                              child: const Text(
                                'OK',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A2C4E),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 4,
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.medical_services_outlined, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Konsultasi',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SCREEN 3 — PROFILE
// ─────────────────────────────────────────────
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PRAKTIKUM PAB',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.white,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A2C4E),
        toolbarHeight: 56,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFFD6E4F0),
              child: Icon(Icons.person, size: 70, color: Color(0xFF1A2C4E)),
            ),
            const SizedBox(height: 16),
            const Text(
              'Ego Jhulang Rizky',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A2C4E),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'NBI: 1462300226',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 24),
            _profileTile(Icons.email, 'Email', 'ego@gmail.com'),
            _profileTile(Icons.phone, 'Telepon', '0823-8923-8737'),
            _profileTile(Icons.location_on, 'Alamat', 'Surabaya'),
            _profileTile(Icons.camera_alt, 'Instagram', '@Escobar505'),
          ],
        ),
      ),
    );
  }

  Widget _profileTile(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F4FA),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF1A2C4E)),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A2C4E),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
