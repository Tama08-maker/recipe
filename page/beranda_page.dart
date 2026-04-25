import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';
import 'package:cherry_toast/cherry_toast.dart';

class BerandaPage extends StatefulWidget {
  final Function(BuildContext) onIsiPendidikan;

  const BerandaPage({
    super.key,
    required this.onIsiPendidikan,
  });

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          children: [
            
            // 🔹 SHOW DIALOG (optional)
            _menuButton(
              text: "Show Dialog",
              color: Colors.grey,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("AlertDialog"),
                    content: const Text("Ini AlertDialog"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            // 🔹 MASUK FORM PENDIDIKAN
            _menuButton(
              text: "Isi Pendidikan",
              color: Colors.blue,
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  assetImagepath: AnimatedImage.confirm,
                  buttonsColor: Colors.blue,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText("Isi data pendidikan"),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      title: const Text("Masuk ke form pendidikan"),
                    ).show(ctx);

                    Navigator.pop(ctx); // tutup dialog
                    widget.onIsiPendidikan(context); // buka form
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 WIDGET BUTTON
  Widget _menuButton({
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Ink(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}