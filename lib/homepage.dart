import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas8/themeprovider.dart';
import 'package:tugas8/username_provider.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeprovider = Provider.of<Themeprovider>(context);
    final usernameProvider = Provider.of<UsernameProvider>(context);

    TextEditingController controller =
        TextEditingController(text: usernameProvider.username);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Tema & Username'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---- SWITCH TEMA ----
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Mode Gelap"),
                Switch(
                  value: themeprovider.isDarkMode,
                  onChanged: (value) {
                    themeprovider.toggleTheme(value);
                  },
                )
              ],
            ),
            const SizedBox(height: 30),

            // ---- INPUT USERNAME ----
            const Text("Nama Pengguna"),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Masukkan nama...",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                usernameProvider.saveUsername(controller.text);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Nama pengguna disimpan")),
                );
              },
              child: const Text("Simpan"),
            ),

            const SizedBox(height: 30),

            // ---- Tampilkan nama tersimpan ----
            Text(
              "Nama kamu: ${usernameProvider.username}",
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
