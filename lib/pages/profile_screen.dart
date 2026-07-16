// import 'package:flutter/material.dart';


// class ProfileScreen extends StatefulWidget {
//   final String? currentToken;
//   const ProfileScreen({super.key, this.currentToken});

//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   final AuthService _authService = AuthService();
//   Data? _profile;
//   bool _isLoading = true;
//   String? _errorMessage;

//   @override
//   void initState() {
//     super.initState();
//     _loadProfile();
//   }

//   Future<void> _loadProfile() async {
//     try {
//       final result = await _authService.getProfile(widget.currentToken);
//       setState(() {
//         _profile = result.data;
//         _isLoading = false;
//       });
//     } catch (e) {
//       setState(() {
//         _errorMessage = e.toString();
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Profile"), centerTitle: true),
//       body: _buildBody(),
//     );
//   }

//   Widget _buildBody() {
//     if (_isLoading) {
//       return const Center(child: CircularProgressIndicator());
//     }

//     if (_errorMessage != null) {
//       return Center(
//         child: Text(
//           _errorMessage!,
//           style: const TextStyle(color: Colors.red),
//           textAlign: TextAlign.center,
//         ),
//       );
//     }

//     if (_profile == null) {
//       return const Center(child: Text("Data profil tidak ditemukan"));
//     }

//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 40)),
//           const SizedBox(height: 16),
//           Text(
//             "Nama: ${_profile!.name ?? '-'}",
//             style: const TextStyle(fontSize: 16),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             "Email: ${_profile!.email ?? '-'}",
//             style: const TextStyle(fontSize: 16),
//           ),
//         ],
//       ),
//     );
//   }
// }