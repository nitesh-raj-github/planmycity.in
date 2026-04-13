import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';

// ─── Smart Image Widget ───────────────────────────────────────────────────────
// Shows: network URL → local file path → placeholder icon
class AppImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final IconData placeholderIcon;
  final Color placeholderColor;

  const AppImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholderIcon = CupertinoIcons.photo,
    this.placeholderColor = AppTheme.primaryBlue,
  });

  @override
  Widget build(BuildContext context) {
    Widget image;

    if (imageUrl.isEmpty) {
      image = _placeholder();
    } else if (imageUrl.startsWith('http')) {
      image = CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (_, __) => _shimmer(),
        errorWidget: (_, __, ___) => _placeholder(),
      );
    } else {
      // Local file path
      image = Image.file(
        File(imageUrl),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }

    if (borderRadius != null) {
      return ClipRRect(borderRadius: borderRadius!, child: image);
    }
    return image;
  }

  Widget _placeholder() {
    return Container(
      width: width,
      height: height,
      color: placeholderColor.withValues(alpha: 0.08),
      child: Center(
        child: Icon(placeholderIcon, size: (height ?? 100) * 0.4, color: placeholderColor.withValues(alpha: 0.4)),
      ),
    );
  }

  Widget _shimmer() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.grey.withValues(alpha: 0.1),
            Colors.grey.withValues(alpha: 0.2),
            Colors.grey.withValues(alpha: 0.1),
          ],
        ),
      ),
    );
  }
}

// ─── Image Picker Helper ──────────────────────────────────────────────────────
class ImagePickerHelper {
  static final _picker = ImagePicker();

  static Future<String?> pickImage(BuildContext context) async {
    String? result;

    await showCupertinoModalPopup(
      context: context,
      builder: (_) => CupertinoActionSheet(
        title: Text('Add Photo', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () async {
              Navigator.pop(context);
              final file = await _picker.pickImage(
                source: ImageSource.camera,
                imageQuality: 80,
                maxWidth: 1200,
              );
              result = file?.path;
            },
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(CupertinoIcons.camera_fill, color: AppTheme.primaryBlue),
              const SizedBox(width: 10),
              Text('Take Photo', style: GoogleFonts.poppins(fontSize: 17, color: AppTheme.primaryBlue)),
            ]),
          ),
          CupertinoActionSheetAction(
            onPressed: () async {
              Navigator.pop(context);
              final file = await _picker.pickImage(
                source: ImageSource.gallery,
                imageQuality: 80,
                maxWidth: 1200,
              );
              result = file?.path;
            },
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(CupertinoIcons.photo_fill_on_rectangle_fill, color: AppTheme.primaryBlue),
              const SizedBox(width: 10),
              Text('Choose from Gallery', style: GoogleFonts.poppins(fontSize: 17, color: AppTheme.primaryBlue)),
            ]),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel', style: GoogleFonts.poppins(fontSize: 17)),
        ),
      ),
    );

    return result;
  }

  static Future<List<String>> pickMultipleImages(BuildContext context) async {
    final files = await _picker.pickMultiImage(imageQuality: 80, maxWidth: 1200);
    return files.map((f) => f.path).toList();
  }
}

// ─── Image Upload Button ──────────────────────────────────────────────────────
class ImageUploadButton extends StatelessWidget {
  final String? currentImageUrl;
  final Function(String path) onImagePicked;
  final double height;
  final BorderRadius borderRadius;
  final IconData icon;
  final Color color;

  const ImageUploadButton({
    super.key,
    this.currentImageUrl,
    required this.onImagePicked,
    this.height = 180,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.icon = CupertinoIcons.house_fill,
    this.color = AppTheme.primaryBlue,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final path = await ImagePickerHelper.pickImage(context);
        if (path != null) onImagePicked(path);
      },
      child: ClipRRect(
        borderRadius: borderRadius,
        child: Stack(
          children: [
            // Image or placeholder
            SizedBox(
              width: double.infinity,
              height: height,
              child: currentImageUrl != null && currentImageUrl!.isNotEmpty
                  ? AppImage(
                      imageUrl: currentImageUrl!,
                      width: double.infinity,
                      height: height,
                      fit: BoxFit.cover,
                      placeholderIcon: icon,
                      placeholderColor: color,
                    )
                  : Container(
                      color: color.withValues(alpha: 0.08),
                      child: Center(
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(icon, size: 52, color: color.withValues(alpha: 0.4)),
                          const SizedBox(height: 10),
                          Text('Tap to add photo', style: GoogleFonts.poppins(fontSize: 14, color: color.withValues(alpha: 0.6))),
                        ]),
                      ),
                    ),
            ),
            // Edit overlay
            Positioned(
              bottom: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  const Icon(CupertinoIcons.camera_fill, color: Colors.white, size: 14),
                  const SizedBox(width: 6),
                  Text(
                    currentImageUrl != null && currentImageUrl!.isNotEmpty ? 'Change Photo' : 'Add Photo',
                    style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
