import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/status.dart';
import '../providers/user_provider.dart';
import '../widgets/user_info_card.dart';

class UserFetchScreen extends StatefulWidget {
  const UserFetchScreen({super.key});

  @override
  State<UserFetchScreen> createState() => _UserFetchScreenState();
}

class _UserFetchScreenState extends State<UserFetchScreen> {
  final _userIdController = TextEditingController();

  @override
  void dispose() {
    _userIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // light pink background, like the design
      backgroundColor: Colors.white,
      body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 30),
            child: Consumer<UserProvider>(
              builder: (context, provider, _) {
                final isFetching = provider.status == Status.loading;

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // USER ID TEXT FIELD
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1200), // Limits width on Desktop
                      child: TextFormField(
                        controller: _userIdController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Colors.green, // green border
                              width: 2,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(500),
                            borderSide: const BorderSide(
                              color: Colors.green,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // FETCH BUTTON
                    SizedBox(
                      width: 140,
                      height: 46,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1565C0), // Make sure to keep your blue color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30), // CHANGE THIS VALUE to make it rounder
                          ),
                        ),
                        onPressed: isFetching
                            ? null
                            : () {
                                final id = _userIdController.text.trim();
                                if (id.isNotEmpty) {
                                  provider.fetchUser(id);
                                }
                              },
                        child: Text(
                          isFetching ? 'Loading...' : 'Fetch User',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // STATE-BASED UI
                    if (provider.status == Status.loading)
                      const CircularProgressIndicator()
                    else if (provider.status == Status.error)
                      Center(
                        child: Text(
                          provider.errorMessage ?? 'Something went wrong',
                          style: const TextStyle(color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                      )
                    else if (provider.status == Status.success &&
                        provider.user != null)
                      UserInfoCard(user: provider.user!)
                    else
                      const Center(
                        child: Text(
                          'Enter a user id and tap Fetch User to see details',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      );
  }
}
