import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class KerjainImagePicker extends StatefulWidget {
  final Function(File?) onImageSelected;
  final String? currentImageUrl;

  const KerjainImagePicker({
    super.key,
    required this.onImageSelected,
    this.currentImageUrl,
  });

  @override
  State<KerjainImagePicker> createState() => _KerjainImagePickerState();
}

class _KerjainImagePickerState extends State<KerjainImagePicker> {
  File? _selectedImage;

  Future<void> _pickImage(ImageSource source) async {
    if (source == ImageSource.camera) {
      var status = await Permission.camera.request();
      if (status.isDenied) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Izin kamera diperlukan', style: TextStyle(color: AppColors.white)),
              backgroundColor: AppColors.red,
              action: SnackBarAction(
                label: 'Buka Pengaturan',
                textColor: AppColors.white,
                onPressed: () => openAppSettings(),
              ),
            ),
          );
        }
        return;
      }
    }

    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
      widget.onImageSelected(_selectedImage);
    }
  }

  void _showPickerOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.dark,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.lightGray, width: 1)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Pilih Sumber Foto', style: AppTextStyles.headingLarge.copyWith(fontSize: 16)),
              ),
              ListTile(
                leading: const Icon(LucideIcons.camera, color: AppColors.red),
                title: Text('Kamera', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white)),
                shape: const Border(bottom: BorderSide(color: AppColors.lightGray, width: 1)),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(LucideIcons.image, color: AppColors.red),
                title: Text('Galeri', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white)),
                shape: const Border(bottom: BorderSide(color: AppColors.lightGray, width: 1)),
                onTap: () {
                  Navigator.pop(context);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(LucideIcons.x, color: AppColors.textGray),
                title: Text('Batal', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray)),
                onTap: () => Navigator.pop(context),
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_selectedImage != null) {
      return Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.file(_selectedImage!, fit: BoxFit.cover),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () {
                setState(() => _selectedImage = null);
                widget.onImageSelected(null);
              },
              child: Container(
                width: 28,
                height: 28,
                color: AppColors.red,
                child: const Icon(LucideIcons.x, color: AppColors.white, size: 14),
              ),
            ),
          ),
        ],
      );
    }

    if (widget.currentImageUrl != null) {
      return Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: CachedNetworkImage(
              imageUrl: widget.currentImageUrl!,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () {
                // Should probably have an event to remove current image if needed
                widget.onImageSelected(null);
              },
              child: Container(
                width: 28,
                height: 28,
                color: AppColors.red,
                child: const Icon(LucideIcons.x, color: AppColors.white, size: 14),
              ),
            ),
          ),
        ],
      );
    }

    return GestureDetector(
      onTap: _showPickerOptions,
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.black,
          border: Border.all(color: AppColors.lightGray, width: 2), // dashed usually requires custom painter, using solid for now
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(LucideIcons.upload, color: AppColors.textGray, size: 36),
            const SizedBox(height: 12),
            Text('Ketuk untuk upload', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textGray, fontSize: 13)),
            const SizedBox(height: 4),
            Text('JPG, PNG max 5MB', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textGray, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
