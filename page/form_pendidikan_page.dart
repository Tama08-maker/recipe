import 'package:flutter/material.dart';

class FormPendidikanPage extends StatefulWidget {
  const FormPendidikanPage({super.key});

  @override
  State<FormPendidikanPage> createState() => _FormPendidikanPageState();
}

class _FormPendidikanPageState extends State<FormPendidikanPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController namaC = TextEditingController();
  final TextEditingController sekolahC = TextEditingController();
  final TextEditingController jurusanC = TextEditingController();
  final TextEditingController skillC = TextEditingController();
  final TextEditingController tanggalC = TextEditingController();

  String? gender;
  String? jenjang;

  List<String> listJenjang = ["SD", "SMP", "SMA", "D3", "S1", "S2"];

  // ================= PILIH TANGGAL =================
  Future<void> pilihTanggal() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1980),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        tanggalC.text = "${picked.day}-${picked.month}-${picked.year}";
      });
    }
  }

  // ================= SUBMIT =================
  void submit() {
    if (_formKey.currentState!.validate()) {
      String hasil = """
Nama: ${namaC.text}
Tanggal Lahir: ${tanggalC.text}
Gender: $gender

Pendidikan:
Jenjang: $jenjang
Sekolah: ${sekolahC.text}
Jurusan: ${jurusanC.text}

Skill:
${skillC.text}
""";

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text("Konfirmasi"),
          content: const Text("Apakah data sudah benar dan ingin disimpan?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Data berhasil disimpan")),
                );

                Navigator.pop(context, hasil); // balik ke Beranda
              },
              child: const Text("Ya, Simpan"),
            ),
          ],
        ),
      );
    }
  }

  // ================= DELETE =================
  void deleteData() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Konfirmasi"),
        content: const Text("Yakin ingin menghapus data?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(ctx);

              setState(() {
                namaC.clear();
                sekolahC.clear();
                jurusanC.clear();
                skillC.clear();
                tanggalC.clear();
                gender = null;
                jenjang = null;
              });

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Data berhasil dihapus")),
              );
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Pendidikan"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: namaC,
                decoration: const InputDecoration(labelText: "Nama Lengkap"),
                validator: (v) => v!.isEmpty ? "Nama wajib diisi" : null,
              ),

              TextFormField(
                controller: tanggalC,
                readOnly: true,
                onTap: pilihTanggal,
                decoration: const InputDecoration(labelText: "Tanggal Lahir"),
                validator: (v) => v!.isEmpty ? "Tanggal wajib diisi" : null,
              ),

              DropdownButtonFormField(
                value: gender,
                hint: const Text("Pilih Gender"),
                items: ["Laki-laki", "Perempuan"]
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => gender = v),
                validator: (v) => v == null ? "Pilih gender" : null,
              ),

              DropdownButtonFormField(
                value: jenjang,
                hint: const Text("Pilih Jenjang"),
                items: listJenjang
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) => setState(() => jenjang = v),
                validator: (v) => v == null ? "Pilih jenjang" : null,
              ),

              TextFormField(
                controller: sekolahC,
                decoration: const InputDecoration(labelText: "Nama Sekolah"),
                validator: (v) => v!.isEmpty ? "Sekolah wajib diisi" : null,
              ),

              TextFormField(
                controller: jurusanC,
                decoration: const InputDecoration(labelText: "Jurusan"),
                validator: (v) => v!.isEmpty ? "Jurusan wajib diisi" : null,
              ),

              TextFormField(
                controller: skillC,
                maxLines: 3,
                decoration: const InputDecoration(labelText: "Masukkan Skill"),
                validator: (v) => v!.isEmpty ? "Skill wajib diisi" : null,
              ),

              const SizedBox(height: 30),

              // 🔥 BUTTON SUBMIT & DELETE
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: submit,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue),
                      child: const Text("Submit"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: deleteData,
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red),
                      child: const Text("Delete"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}