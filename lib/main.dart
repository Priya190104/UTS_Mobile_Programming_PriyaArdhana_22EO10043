import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Warna utama sesuai mockup (biru tua + putih + abu lembut)
const Color primaryBlue = Color.fromARGB(200, 1, 77, 255);
const Color secondaryBlue = Color.fromARGB(255, 0, 127, 255);
const Color thirdBlue = Color.fromARGB(255, 0, 191, 255);
const Color lightBlue = Color.fromARGB(255, 118, 209, 255);
const Color lightGray = Color(0xFFF2F2F2);
const Color darkText = Color(0xFF333333);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Stok Barang',
      theme: ThemeData(
        scaffoldBackgroundColor: lightGray,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryBlue,

          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 20,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(color: Colors.grey),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardPage(),
        '/daftar': (context) => const DaftarBarangPage(),
        '/tambah': (context) => const TambahBarangPage(),
        '/riwayat': (context) => const RiwayatStokPage(),
        '/detail': (context) => const DetailBarangPage(),
        '/update': (context) => const UpdateStokPage(),
        '/edit': (context) => const EditBarangPage(),
      },
    );
  }
}

// ------------------------------
// DASHBOARD
// ------------------------------
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  Widget menuButton(String title, Function() onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: ElevatedButton(
        onPressed: onTap,
        child: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("DASHBOARD")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment(0, -0.7), // makin negatif = makin ke atas
              child: Image.asset("icon/logo.png", width: 150, height: 150),
            ),

            const SizedBox(height: 10),
            menuButton(
              "DAFTAR BARANG",
              () => Navigator.pushNamed(context, "/daftar"),
            ),
            menuButton(
              "TAMBAH BARANG",
              () => Navigator.pushNamed(context, "/tambah"),
            ),
            menuButton(
              "RIWAYAT STOK",
              () => Navigator.pushNamed(context, "/riwayat"),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------
// DAFTAR BARANG
// ------------------------------
class DaftarBarangPage extends StatelessWidget {
  const DaftarBarangPage({super.key});

  Widget barangTile(
    BuildContext context, {
    required String name,
    required int qty,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(fontSize: 16)),
          Text(
            'QTY: $qty',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // dummy data
    final items = List.generate(
      6,
      (i) => {'name': 'Nama Barang ${i + 1}', 'qty': (i + 1) * 3},
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Barang')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(labelText: 'Cari Barang'),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder:
                  (context, index) => InkWell(
                    onTap: () => Navigator.pushNamed(context, '/detail'),
                    child: barangTile(
                      context,
                      name: items[index]['name'] as String,
                      qty: items[index]['qty'] as int,
                    ),
                  ),
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kembali', style: TextStyle(color: primaryBlue)),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

// ------------------------------
// TAMBAH BARANG
// ------------------------------
class TambahBarangPage extends StatelessWidget {
  const TambahBarangPage({super.key});

  Widget field(String text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const TextField(),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("TAMBAH BARANG")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          field("NAMA BARANG"),
          field("KODE BARANG"),
          field("KATEGORI"),
          field("STOK AWAL"),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: () {}, child: const Text("SIMPAN")),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("KEMBALI", style: TextStyle(color: primaryBlue)),
          ),
        ],
      ),
    );
  }
}

// ------------------------------
// RIWAYAT STOK
// ------------------------------
class RiwayatStokPage extends StatelessWidget {
  const RiwayatStokPage({super.key});

  Widget historyTile({required String name, required String change}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primaryBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name),
          Text(change, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final history = [
      {'name': 'Nama Barang 1', 'change': 'Kurang 1'},
      {'name': 'Nama Barang 2', 'change': 'Tambah 3'},
      {'name': 'Nama Barang 3', 'change': 'Kurang 2'},
      {'name': 'Nama Barang 4', 'change': 'Tambah 5'},
      {'name': 'Nama Barang 5', 'change': 'Tambah 1'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Stok')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(labelText: 'Cari Barang'),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: history.length,
              itemBuilder:
                  (context, index) => historyTile(
                    name: history[index]['name'] as String,
                    change: history[index]['change'] as String,
                  ),
            ),
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("KEMBALI", style: TextStyle(color: primaryBlue)),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

// ------------------------------
// DETAIL BARANG
// ------------------------------
class DetailBarangPage extends StatelessWidget {
  const DetailBarangPage({super.key});

  Widget info(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // dummy detail
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Barang')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            info('Nama Barang', 'Barang A'),
            info('Kode Barang', 'BRG001'),
            info('Kategori', 'ATK'),
            info('Stok', '25'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/update'),
              child: const Text('Update Stok'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/edit'),
              child: const Text('Edit'),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Kembali',
                  style: TextStyle(color: primaryBlue),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

// ------------------------------
// UPDATE STOK
// ------------------------------
class UpdateStokPage extends StatelessWidget {
  const UpdateStokPage({super.key});

  Widget field(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const TextField(),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("UPDATE STOK")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text("NAMA BARANG: Barang A", style: TextStyle(fontSize: 16)),
          const SizedBox(height: 6),
          const Text("KODE BARANG: BRG001", style: TextStyle(fontSize: 16)),
          const SizedBox(height: 6),
          const Text("KATEGORI: ATK", style: TextStyle(fontSize: 16)),
          const SizedBox(height: 20),
          field("PENGGUNAAN STOK"),
          field("PENAMBAHAN STOK"),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: () {}, child: const Text("SIMPAN")),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("KEMBALI", style: TextStyle(color: primaryBlue)),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

// ------------------------------
// EDIT BARANG
// ------------------------------
class EditBarangPage extends StatelessWidget {
  const EditBarangPage({super.key});

  Widget field(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        const TextField(),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("EDIT BARANG")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          field("NAMA BARANG"),
          field("KODE BARANG"),
          field("KATEGORI"),
          const SizedBox(height: 10),
          ElevatedButton(onPressed: () {}, child: const Text("SIMPAN")),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("KEMBALI", style: TextStyle(color: primaryBlue)),
          ),
        ],
      ),
    );
  }
}
