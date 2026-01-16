import 'dart:typed_data';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class PreviewPage extends StatefulWidget {
  final Uint8List imageBytes;

  const PreviewPage({super.key, required this.imageBytes});

  @override
  State<PreviewPage> createState() => _PreviewPageState();
}

class _PreviewPageState extends State<PreviewPage> {
  Future<void> saveToGallery() async {
    try {
      final result = await ImageGallerySaverPlus.saveImage(
        widget.imageBytes,
        name: "grid_${DateTime.now().millisecondsSinceEpoch}",
        quality: 100,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result['isSuccess'] == true
                ? "Saved to Gallery 🎉"
                : "Save failed ❌",
          ),
        ),
      );
    } catch (e) {
      debugPrint("SAVE ERROR: $e");
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Something went wrong ❌")));
    }
  }

  Future<void> shareImage() async {
    try {
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/shared_image.png';
      final file = File(filePath);
      await file.writeAsBytes(widget.imageBytes);

      await Share.shareXFiles([XFile(filePath)]);
    } catch (e) {
      debugPrint("SHARE ERROR: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Preview",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),

      body: Padding(
        padding: EdgeInsetsGeometry.only(
          left: 20,
          top: 30,
          right: 20,
          bottom: 20,
        ),
        child: Column(
          children: [
            Center(child: Image.memory(widget.imageBytes, fit: BoxFit.contain)),
            SizedBox(height: 50),
            Row(
              children: [
                Expanded(
                  child: _buildButton(
                    icon: Icons.home_rounded,
                    label: "Home",
                    color: Colors.grey[800]!,
                    onTap: () =>
                        Navigator.popUntil(context, (route) => route.isFirst),
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: _buildButton(
                    icon: Icons.share_rounded,
                    label: "Share",
                    color: Colors.blueAccent,
                    onTap: shareImage,
                  ),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: _buildGradientButton(
                    icon: Icons.download_rounded,
                    label: "Save",
                    onTap: saveToGallery,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      onPressed: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 20, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontSize: 15, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: const LinearGradient(
            colors: [Color(0xFFff7f50), Color(0xFFff4500)],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.orangeAccent,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 20, color: Colors.white),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
