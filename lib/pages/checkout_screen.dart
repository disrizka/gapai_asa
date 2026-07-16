import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gapai_asa/model/checkout_model.dart';
import 'package:gapai_asa/service/auth_service.dart';
import 'package:gapai_asa/service/geo_service.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CheckoutScreen extends StatefulWidget {
  final String? currentToken;

  const CheckoutScreen({super.key, this.currentToken});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final Completer<GoogleMapController> _controller =
      Completer<GoogleMapController>();
  final Geocoding _geocoding = Geocoding();

  bool _isLoading = true;
  bool _isCheckingOut = false;

  String _currentAddress = "Mencari lokasi...";
  double _currentLat = 0;
  double _currentLong = 0;

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    setState(() => _isLoading = true);

    final LatLng userLocation = await determineUserLocation();
    await _getAddressFromLatLng(userLocation);

    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _getAddressFromLatLng(LatLng position) async {
    try {
      final List<Placemark> placemarks = await _geocoding
          .placemarkFromCoordinates(position.latitude, position.longitude);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        setState(() {
          _currentAddress =
              "${place.street}, ${place.subLocality}, ${place.locality}";
          _currentLat = position.latitude;
          _currentLong = position.longitude;
        });
      } else {
        setState(() {
          _currentAddress = "Alamat tidak ditemukan";
          _currentLat = position.latitude;
          _currentLong = position.longitude;
        });
      }
    } catch (e) {
      debugPrint("Error reverse geocoding: $e");
      setState(() {
        _currentAddress = "Alamat tidak ditemukan";
        _currentLat = position.latitude;
        _currentLong = position.longitude;
      });
    }
  }

  void _showSnackBar(String message, {required bool success}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: success ? Colors.green : Colors.red,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _handleCheckout() async {
    setState(() => _isCheckingOut = true);

    try {
      final rawResponse = await AuthService().checkout(
        lat: _currentLat,
        lng: _currentLong,
        address: _currentAddress,
        token: widget.currentToken,
      );

      final CheckoutResponse response = CheckoutResponse.fromJson(rawResponse);
      final message = response.message ?? "Checkout berhasil";

      _showSnackBar(message, success: true);

      await Future.delayed(const Duration(milliseconds: 800));
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      _showSnackBar(
        e.toString().replaceFirst("Exception: ", ""),
        success: false,
      );
    } finally {
      if (mounted) setState(() => _isCheckingOut = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Absen Keluar"), centerTitle: true),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                GoogleMap(
                  myLocationEnabled: true,
                  mapType: MapType.normal,
                  initialCameraPosition: CameraPosition(
                    target: LatLng(_currentLat, _currentLong),
                    zoom: 15,
                  ),
                  onMapCreated: (controller) {
                    _controller.complete(controller);
                  },
                ),

                Positioned(
                  top: 16,
                  right: 16,
                  child: FloatingActionButton(
                    mini: true,
                    heroTag: "fab_refresh_checkout",
                    onPressed: _fetchLocation,
                    child: const Icon(Icons.my_location),
                  ),
                ),

                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 8),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.location_pin, color: Colors.red),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                _currentAddress,
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _isCheckingOut ? null : _handleCheckout,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: _isCheckingOut
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Text("Selesai"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
