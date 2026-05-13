import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/kerjain_input.dart';
import '../../../shared/widgets/kerjain_button.dart';
import '../../../shared/widgets/image_picker_widget.dart';

class ServiceFormScreen extends StatefulWidget {
  final bool isEdit;
  final String? id;

  const ServiceFormScreen({super.key, required this.isEdit, this.id});

  @override
  State<ServiceFormScreen> createState() => _ServiceFormScreenState();
}

class _ServiceFormScreenState extends State<ServiceFormScreen> {
  final _titleController = TextEditingController();
  final _priceController = TextEditingController();
  final _descController = TextEditingController();
  String _selectedCategory = 'Pilih kategori';
  bool _isActive = true;

  final List<String> _categories = [
    'Desain',
    'Programming',
    'Video',
    'Marketing',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _showCategoryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.dark,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.lightGray, width: 1),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ..._categories.map((cat) {
                final isSelected = _selectedCategory == cat;
                return ListTile(
                  title: Text(
                    cat,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  trailing: isSelected
                      ? const Icon(LucideIcons.check, color: AppColors.red)
                      : null,
                  shape: const Border(
                    bottom: BorderSide(color: AppColors.lightGray, width: 1),
                  ),
                  onTap: () {
                    setState(() => _selectedCategory = cat);
                    Navigator.pop(context);
                  },
                );
              }),
              SizedBox(height: MediaQuery.of(context).padding.bottom),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        title: Text(
          widget.isEdit ? 'Edit Layanan' : 'Tambah Layanan',
          style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: AppColors.white),
          onPressed: () => context.pop(),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.lightGray, height: 1),
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 180,
                child: KerjainImagePicker(onImageSelected: (file) {}),
              ),
              const SizedBox(height: 16),

              KerjainInput(
                label: 'Judul Layanan',
                hint: 'Masukkan judul...',
                controller: _titleController,
              ),
              const SizedBox(height: 12),

              Text(
                'Kategori',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: _showCategoryPicker,
                child: Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: AppColors.midGray,
                    border: Border.all(color: AppColors.lightGray, width: 1),
                  ),
                  child: Row(
                    children: [
                      Text(
                        _selectedCategory,
                        style: AppTextStyles.bodyLarge.copyWith(
                          color: _selectedCategory == 'Pilih kategori'
                              ? AppColors.textGray
                              : AppColors.white,
                          fontSize: 15,
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        LucideIcons.chevronDown,
                        color: AppColors.textGray,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              KerjainInput(
                label: 'Harga (Rp)',
                hint: '0',
                controller: _priceController,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),

              KerjainInput(
                label: 'Deskripsi',
                hint: 'Ceritakan detail layanan...',
                controller: _descController,
                keyboardType: TextInputType.multiline,
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Text(
                    'Status Layanan (Aktif)',
                    style: AppTextStyles.bodyLarge.copyWith(fontSize: 14),
                  ),
                  const Spacer(),
                  Switch(
                    value: _isActive,
                    onChanged: (val) => setState(() => _isActive = val),
                    activeThumbColor: AppColors.red,
                    activeTrackColor: AppColors.red.withOpacity(0.5),
                    inactiveThumbColor: AppColors.textGray,
                    inactiveTrackColor: AppColors.midGray,
                  ),
                ],
              ),
              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: KerjainButton(
                  label: 'Simpan Layanan',
                  onPressed: () {
                    // Save logic
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Layanan berhasil disimpan',
                          style: TextStyle(color: AppColors.white),
                        ),
                        backgroundColor: AppColors.red,
                      ),
                    );
                    context.pop();
                  },
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
