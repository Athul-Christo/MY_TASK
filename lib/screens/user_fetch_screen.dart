import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../widgets/user_info_card.dart';

class UserFetchScreen extends StatefulWidget {
  const UserFetchScreen({super.key});

  @override
  State<UserFetchScreen> createState() => _UserFetchScreenState();
}

class _UserFetchScreenState extends State<UserFetchScreen> {
  final TextEditingController _userIdController = TextEditingController();
  final ApiService _apiService = ApiService();

  bool _isLoading = false;
  User? _user;
  String? _error;

  Future<void> _fetchUser() async {
    final id = _userIdController.text.trim();
    if (id.isEmpty) {
      setState(() => _error = "Please enter a user ID.");
      return;
    }

    setState(() {
      _isLoading = true;
      _error = null;
      _user = null;
    });

    try {
      final user = await _apiService.fetchUser(id);
      setState(() => _user = user);
    } catch (e) {
      setState(() => _error = e.toString().replaceAll("Exception: ", ""));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _userIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDEFF4),
      appBar: AppBar(
        title: const Text('Fetch User Details'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: _userIdController,
                  decoration: const InputDecoration(
                    labelText: 'User ID',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _isLoading ? null : _fetchUser,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white))
                      : const Text('Fetch User'),
                ),
                const SizedBox(height: 30),
                if (_user != null)
                  UserInfoCard(user: _user!)
                else if (_error != null)
                  Text(_error!, style: const TextStyle(color: Colors.red))
                else
                  const Text('Enter a User ID to fetch data',
                      style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
