import 'dart:async';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

const Color kCoklat = Color(0xFF6B3F1D);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kopi Nusantara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: kCoklat, useMaterial3: true),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}


class _LandingPageState extends State<LandingPage> {
  final _berandaKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _contactKey = GlobalKey();
  final _formKey = GlobalKey<FormState>();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final lebar = MediaQuery.of(context).size.width;
    final layarBesar = lebar > 700;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kCoklat,
        foregroundColor: Colors.white,
        title: const Text('☕ Kopi Nusantara'),
        actions: layarBesar
            ? [
                TextButton(
                    onPressed: () => _scrollTo(_berandaKey),
                    child: const Text('Beranda',
                        style: TextStyle(color: Colors.white))),
                TextButton(
                    onPressed: () => _scrollTo(_aboutKey),
                    child: const Text('About',
                        style: TextStyle(color: Colors.white))),
                TextButton(
                    onPressed: () => _scrollTo(_contactKey),
                    child: const Text('Contact',
                        style: TextStyle(color: Colors.white))),
                const SizedBox(width: 12),
              ]
            : null,
      ),
      // Di layar kecil, menu muncul sebagai drawer (ikon hamburger)
      drawer: layarBesar
          ? null
          : Drawer(
              child: ListView(
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(color: kCoklat),
                    child: Text('Menu',
                        style: TextStyle(color: Colors.white, fontSize: 24)),
                  ),
                  ListTile(
                    leading: const Icon(Icons.home),
                    title: const Text('Beranda'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_berandaKey);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.info),
                    title: const Text('About'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_aboutKey);
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.mail),
                    title: const Text('Contact'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(_contactKey);
                    },
                  ),
                ],
              ),
            ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Carousel promo
            Container(key: _berandaKey, child: const PromoCarousel()),

            // Card menu
            _batasLebar(
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text('Menu Favorit',
                        style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: kCoklat)),
                    const SizedBox(height: 16),
                    const Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      alignment: WrapAlignment.center,
                      children: [
                        MenuCard(
                            emoji: '☕',
                            nama: 'Kopi Susu Aren',
                            deskripsi: 'Kopi dengan susu dan gula aren asli.',
                            harga: 'Rp 18.000'),
                        MenuCard(
                            emoji: '🍵',
                            nama: 'Matcha Latte',
                            deskripsi: 'Matcha lembut dengan susu segar.',
                            harga: 'Rp 22.000'),
                        MenuCard(
                            emoji: '🥐',
                            nama: 'Croissant',
                            deskripsi: 'Renyah di luar, lembut di dalam.',
                            harga: 'Rp 15.000'),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // About
            Container(
              key: _aboutKey,
              width: double.infinity,
              color: const Color(0xFFFFF3E0),
              child: _batasLebar(
                const Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    children: [
                      Text('About',
                          style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: kCoklat)),
                      SizedBox(height: 12),
                      Text(
                        'Kopi Nusantara adalah kedai kopi sederhana yang menyajikan kopi lokal dengan harga ramah mahasiswa. Kami percaya secangkir kopi yang enak bisa membuat belajar dan ngobrol jadi lebih menyenangkan.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, height: 1.5),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Contact
            Container(
              key: _contactKey,
              child: _batasLebar(
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Column(
                        children: [
                          const Text('Contact',
                              style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: kCoklat)),
                          const SizedBox(height: 16),
                          TextFormField(
                            decoration: const InputDecoration(
                                labelText: 'Nama',
                                border: OutlineInputBorder()),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Nama wajib diisi'
                                : null,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            decoration: const InputDecoration(
                                labelText: 'Email',
                                border: OutlineInputBorder()),
                            validator: (v) => (v == null || !v.contains('@'))
                                ? 'Email tidak valid'
                                : null,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            maxLines: 4,
                            decoration: const InputDecoration(
                                labelText: 'Pesan',
                                border: OutlineInputBorder()),
                            validator: (v) => (v == null || v.trim().isEmpty)
                                ? 'Pesan wajib diisi'
                                : null,
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'Terima kasih! Pesanmu sudah terkirim.')),
                                  );
                                  _formKey.currentState!.reset();
                                }
                              },
                              child: const Text('Kirim'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // Footer
            Container(
              width: double.infinity,
              color: const Color(0xFF2B2118),
              padding: const EdgeInsets.all(16),
              child: const Text(
                '© 2026 Kopi Nusantara. Tugas landing page.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _batasLebar(Widget child) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: child,
      ),
    );
  }
}

// ---------- Carousel ----------

class _Slide {
  final String judul;
  final String teks;
  final List<Color> warna;
  const _Slide(this.judul, this.teks, this.warna);
}

class PromoCarousel extends StatefulWidget {
  const PromoCarousel({super.key});

  @override
  State<PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<PromoCarousel> {
  final PageController _controller = PageController();
  Timer? _timer;
  int _index = 0;

  static const List<_Slide> _slides = [
    _Slide('Promo Kopi Susu Gula Aren', 'Diskon 20% setiap hari Senin–Jumat',
        [Color(0xFF8B5A2B), Color(0xFFC68642)]),
    _Slide('Beli 2 Gratis 1', 'Khusus pembelian lewat aplikasi bulan ini',
        [Color(0xFFB23A48), Color(0xFFE07A5F)]),
    _Slide('Menu Baru: Matcha Latte', 'Segar, creamy, cocok untuk teman belajar',
        [Color(0xFF2D6A4F), Color(0xFF74A57F)]),
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) => _pindah(_index + 1));
  }

  void _pindah(int ke) {
    if (!_controller.hasClients) return;
    final tujuan = (ke + _slides.length) % _slides.length;
    _controller.animateToPage(
      tujuan,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: _slides.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              final s = _slides[i];
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: s.warna,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 56),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(s.judul,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(s.teks,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            color: Colors.white, fontSize: 16)),
                  ],
                ),
              );
            },
          ),
          Positioned(
            left: 4,
            top: 0,
            bottom: 0,
            child: IconButton(
              color: Colors.white,
              icon: const Icon(Icons.chevron_left, size: 32),
              onPressed: () => _pindah(_index - 1),
            ),
          ),
          Positioned(
            right: 4,
            top: 0,
            bottom: 0,
            child: IconButton(
              color: Colors.white,
              icon: const Icon(Icons.chevron_right, size: 32),
              onPressed: () => _pindah(_index + 1),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_slides.length, (i) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i == _index ? Colors.white : Colors.white54,
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Card ----------

class MenuCard extends StatelessWidget {
  final String emoji;
  final String nama;
  final String deskripsi;
  final String harga;

  const MenuCard({
    super.key,
    required this.emoji,
    required this.nama,
    required this.deskripsi,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Card(
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 48)),
              const SizedBox(height: 8),
              Text(nama,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(deskripsi, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(harga,
                  style: const TextStyle(
                      color: Color(0xFFB23A48), fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
