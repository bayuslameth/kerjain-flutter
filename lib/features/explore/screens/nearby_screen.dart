import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:lucide_flutter/lucide_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class NearbyScreen extends StatefulWidget {
  const NearbyScreen({super.key});

  @override
  State<NearbyScreen> createState() => _NearbyScreenState();
}

class _NearbyScreenState extends State<NearbyScreen> {
  final MapController _mapController = MapController();
  final PageController _pageController = PageController(viewportFraction: 0.9);
  
  // Dummy data
  final LatLng _userLocation = const LatLng(-6.200000, 106.816666);
  final List<Map<String, dynamic>> _freelancers = [
    {
      'id': '1',
      'name': 'Budi Santoso',
      'initials': 'B',
      'category': 'Graphic Designer',
      'lat': -6.205000,
      'lng': 106.820000,
      'distance': '1.2 km',
      'rating': '4.8',
      'reviews': '32',
    },
    {
      'id': '2',
      'name': 'Dewi Lestari',
      'initials': 'D',
      'category': 'Web Developer',
      'lat': -6.195000,
      'lng': 106.810000,
      'distance': '2.3 km',
      'rating': '5.0',
      'reviews': '48',
    },
  ];

  int _selectedFreelancerIndex = -1;
  String _selectedRadius = '10km';
  final List<String> _radiusOptions = ['5km', '10km', '25km', '50km'];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onFreelancerSelected(int index) {
    setState(() {
      _selectedFreelancerIndex = index;
    });
    final f = _freelancers[index];
    _mapController.move(LatLng(f['lat'], f['lng']), 14.0);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _recenterMap() {
    _mapController.move(_userLocation, 13.0);
    setState(() {
      _selectedFreelancerIndex = -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          // BOTTOM LAYER - Map
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _userLocation,
              initialZoom: 13.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              ),
              MarkerLayer(
                markers: [
                  // User Marker
                  Marker(
                    point: _userLocation,
                    width: 40,
                    height: 40,
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        border: Border.all(color: AppColors.white, width: 2),
                      ),
                      child: const Icon(LucideIcons.mapPin, color: AppColors.white, size: 20),
                    ),
                  ),
                  // Freelancer Markers
                  ...List.generate(_freelancers.length, (index) {
                    final f = _freelancers[index];
                    final isSelected = _selectedFreelancerIndex == index;
                    return Marker(
                      point: LatLng(f['lat'], f['lng']),
                      width: 36,
                      height: 36,
                      child: GestureDetector(
                        onTap: () => _onFreelancerSelected(index),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.red : AppColors.dark,
                            border: Border.all(color: isSelected ? AppColors.white : AppColors.red, width: 2),
                          ),
                          child: Center(
                            child: Text(
                              f['initials'],
                              style: AppTextStyles.bodyMedium.copyWith(color: AppColors.white, fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ],
          ),

          // TOP LAYER - UI
          
          // Top Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              color: AppColors.black.withOpacity(0.9),
              padding: EdgeInsets.fromLTRB(20, MediaQuery.of(context).padding.top + 12, 20, 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.lightGray, width: 1)),
              ),
              child: Row(
                children: [
                  Text('Freelancer Terdekat', style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600, fontSize: 16)),
                  const Spacer(),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: _radiusOptions.map((opt) {
                        final isSelected = _selectedRadius == opt;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedRadius = opt),
                          child: Container(
                            margin: const EdgeInsets.only(left: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.red : AppColors.midGray,
                            ),
                            child: Text(
                              opt,
                              style: AppTextStyles.bodySmall.copyWith(
                                color: isSelected ? AppColors.white : AppColors.textGray,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Panel
          Positioned(
            bottom: 64, // Above bottom nav
            left: 0,
            right: 0,
            child: SizedBox(
              height: 180,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _selectedFreelancerIndex = index);
                  final f = _freelancers[index];
                  _mapController.move(LatLng(f['lat'], f['lng']), 14.0);
                },
                itemCount: _freelancers.length,
                itemBuilder: (context, index) {
                  final f = _freelancers[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.dark,
                      border: Border.all(color: AppColors.lightGray, width: 1),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: AppColors.red,
                          child: Text(f['initials'], style: AppTextStyles.bodyLarge.copyWith(fontSize: 16)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(f['name'], style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.w600, fontSize: 15)),
                              const SizedBox(height: 2),
                              Text(f['category'], style: AppTextStyles.bodySmall.copyWith(color: AppColors.textGray, fontSize: 12)),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(LucideIcons.mapPin, color: AppColors.red, size: 12),
                                  const SizedBox(width: 4),
                                  Text(f['distance'], style: AppTextStyles.bodySmall.copyWith(color: AppColors.red, fontWeight: FontWeight.w600, fontSize: 12)),
                                  const SizedBox(width: 12),
                                  const Icon(LucideIcons.star, color: AppColors.red, size: 12),
                                  const SizedBox(width: 4),
                                  Text(f['rating'], style: AppTextStyles.bodySmall.copyWith(color: AppColors.white, fontSize: 12)),
                                  const SizedBox(width: 4),
                                  Text('(${f['reviews']})', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textGray, fontSize: 12)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () => context.go('/services'),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.red),
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                            minimumSize: const Size(60, 32),
                            padding: EdgeInsets.zero,
                          ),
                          child: Text('Lihat', style: AppTextStyles.bodySmall.copyWith(color: AppColors.red)),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          // Center FAB
          Positioned(
            bottom: 260, // Above bottom panel
            right: 20,
            child: GestureDetector(
              onTap: _recenterMap,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.dark,
                  border: Border.all(color: AppColors.lightGray, width: 1),
                ),
                child: const Icon(LucideIcons.locateFixed, color: AppColors.white, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
