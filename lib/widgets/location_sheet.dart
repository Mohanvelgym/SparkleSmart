import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sparkle_smart/common/Toast/common_toast.dart';
import 'package:sparkle_smart/utils/theme.dart';

class LocationSheet {
  static Future<void> show(
      BuildContext context, String? registeredAddress) async {
    String currentAddress = 'Fetching location...';

    // Show loading dialog (undismissible)
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Row(
          children: const [
            CircularProgressIndicator(strokeWidth: 2),
            SizedBox(width: 16),
            Expanded(child: Text("Fetching location...")),
          ],
        ),
      ),
    );

    try {
      // Loop until location services are enabled
      while (!await Geolocator.isLocationServiceEnabled()) {
        await Geolocator.openLocationSettings();
        await Future.delayed(const Duration(seconds: 2));
      }

      // Loop until permission is granted
      LocationPermission permission = await Geolocator.checkPermission();
      while (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        permission = await Geolocator.requestPermission();

        if (permission == LocationPermission.deniedForever) {
          await Geolocator.openAppSettings();
          await Future.delayed(const Duration(seconds: 2));
        }

        await Future.delayed(const Duration(milliseconds: 500));
      }

      // Step 3: Try to get high-accuracy GPS position
      Position? position;
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.bestForNavigation,
          timeLimit: const Duration(seconds: 10),
        );
      } catch (_) {
        // Fallback to last known position
        position = await Geolocator.getLastKnownPosition();
      }

      if (position == null) throw Exception('Unable to determine location.');

      // Step 5: Fetch address using coordinates
      final placemarks =
          await placemarkFromCoordinates(position.latitude, position.longitude);
      final placemark = placemarks.first;

      String name = placemark.name ?? '';
      String street = placemark.street ?? '';
      String area = placemark.subLocality ?? '';
      String city = placemark.locality ?? '';
      String pin = placemark.postalCode ?? '';
      String state = placemark.administrativeArea ?? '';

      List<String> parts = [];
      if (name.isNotEmpty) parts.add(name);
      if (street.isNotEmpty && street != name) parts.add(street);
      if (area.isNotEmpty) parts.add(area);
      if (city.isNotEmpty) parts.add(city);
      if (pin.isNotEmpty) parts.add(pin);
      if (state.isNotEmpty) parts.add(state);

      currentAddress = parts.join(', ');
    } catch (e) {
      currentAddress = "Unable to fetch location. Please try again.";
    }

    if (!context.mounted) return;

    Navigator.of(context, rootNavigator: true).pop(); // Remove loading dialog

    // Show bottom sheet with location options
    showModalBottomSheet(
      useSafeArea: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        String selectedAddress = currentAddress;
        String selectedKey = 'current';

        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Confirm Delivery Address",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Choose your preferred address to continue with joining.",
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 24),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAddress = currentAddress;
                        selectedKey = 'current';
                      });
                    },
                    child: _locationTile(
                      "📍 Current Location",
                      currentAddress,
                      isSelected: selectedKey == 'current',
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAddress = registeredAddress ?? 'Not Provided';
                        selectedKey = 'registered';
                      });
                    },
                    child: _locationTile(
                      "🏠 Registered Address",
                      registeredAddress ?? 'Not Provided',
                      isSelected: selectedKey == 'registered',
                    ),
                  ),
                  const SizedBox(height: 32),
                  SafeArea(
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                          ToastHelper.showToast(context: context,
                              message: 'Selected address: $selectedAddress');
                              context.pop();
                        },
                        icon: const Icon(
                          Icons.verified_user_outlined,
                          size: 20,
                          color: Colors.white,
                        ),
                        label:  Text(
                          "Continue",
                          style: AppTheme.buttonTextStyle,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  static Widget _locationTile(String title, String address,
      {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            isSelected ? Colors.black.withOpacity(0.05) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? Colors.black87 : Colors.grey.shade300,
          width: 1.2,
        ),
        boxShadow: isSelected
            ? [
                const BoxShadow(
                  color: Colors.black12,
                  blurRadius: 6,
                  offset: Offset(0, 2),
                )
              ]
            : [],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: isSelected ? Colors.black87 : Colors.black54,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            address,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

Color getColorForPercentage(int percentage) {
  if (percentage >= 70) {
    return Colors.green[700]!;
  } else if (percentage >= 40) {
    return Colors.orange[700]!;
  } else {
    return Colors.red[700]!;
  }
}
