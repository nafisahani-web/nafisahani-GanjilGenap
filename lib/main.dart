import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GanjilGenapPage(),
    );
  }
}

class GanjilGenapPage extends StatefulWidget {
  const GanjilGenapPage({super.key});

  @override
  State<GanjilGenapPage> createState() => _GanjilGenapPageState();
}

class _GanjilGenapPageState extends State<GanjilGenapPage> {
  TextEditingController controller = TextEditingController();
  String hasil = "";

  void cekAngka() {
    int? angka = int.tryParse(controller.text);

    if (controller.text.isEmpty) {
      hasil = "Input tidak boleh kosong";
    } else if (angka == null) {
      hasil = "Input harus angka";
    } else if (angka % 2 == 0) {
      hasil = "Genap";
    } else {
      hasil = "Ganjil";
    }

    setState(() {});
  }

  Color getWarna() {
    if (hasil.contains("tidak") || hasil.contains("harus")) {
      return Colors.red;
    }
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        title: const Text("Cek Ganjil Genap"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Nama: nafisahani",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text("NPM: 247006516037"),

            const SizedBox(height: 20),

            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan angka",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding:
                const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              onPressed: cekAngka,
              child: const Text("Cek"),
            ),

            const SizedBox(height: 20),

            Text(
              hasil,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: getWarna(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}