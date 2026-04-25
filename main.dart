import 'package:flutter/material.dart';
import 'package:android_project/page/beranda_page.dart';
import 'package:android_project/page/profile_page.dart';
import 'package:android_project/page/form_pendidikan_page.dart';
import 'package:android_project/page/list_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int currentPage = 0;
  String pendidikan = "-";

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      // 🔹 Beranda
      BerandaPage(
        onIsiPendidikan: (ctx) async {
          final result = await Navigator.push(
            ctx,
            MaterialPageRoute(
              builder: (context) => const FormPendidikanPage(),
            ),
          );

if (result != null) {
  setState(() {
    pendidikan = result;
    currentPage = 0; // ✅ tetap di Beranda
  });
}
        },
      ),

      // 🔹 Profile
      ProfilePage(pendidikan: pendidikan),

      // 🔹 List
      const ListPage(),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        body: pages[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) {
            setState(() {
              currentPage = i;
            });
          },
          items: [
            SalomonBottomBarItem(
              icon: const Icon(Icons.home),
              title: const Text("Beranda"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.person),
              title: const Text("Profile"),
              selectedColor: Colors.blue,
            ),
            SalomonBottomBarItem(
              icon: const Icon(Icons.list),
              title: const Text("List"),
              selectedColor: Colors.blue,
            ),
          ],
        ),
      ),
    );
  }
}
