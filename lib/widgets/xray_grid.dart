import 'dart:io';
import 'package:flutter/material.dart';
import 'package:clinic_manager/models/xray.dart';
import 'package:photo_view/photo_view.dart';

class XRayGrid extends StatelessWidget {
  final List<XRay> xrays;
  final void Function(XRay x) onDelete;

  const XRayGrid({super.key, required this.xrays, required this.onDelete});

  void _openViewer(BuildContext context, XRay x) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('X-ray Viewer')),
          body: PhotoView(
            imageProvider: FileImage(File(x.filePath)),
            backgroundDecoration: const BoxDecoration(color: Colors.black),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: xrays.length,
      itemBuilder: (context, i) {
        final x = xrays[i];
        return GestureDetector(
          onTap: () => _openViewer(context, x),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.file(
                File(x.filePath),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Center(child: Icon(Icons.broken_image)),
              ),
              Positioned(
                right: 4,
                top: 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    color: Colors.black54,
                    child: IconButton(
                      onPressed: () => onDelete(x),
                      icon: const Icon(Icons.delete, color: Colors.white),
                      tooltip: 'Delete',
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
