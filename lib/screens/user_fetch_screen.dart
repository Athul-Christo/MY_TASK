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
  final _userIdController = TextEditingController(text: '1');

  @override
  void dispose() {
    _userIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // light pink background, like the design
      backgroundColor: const Color(0xFFFFF4FB),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Consumer<UserProvider>(
              builder: (context, provider, _) {
                final isFetching = provider.status == Status.loading;

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // USER ID TEXT FIELD
                    TextFormField(
                      controller: _userIdController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: '1',
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 16,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: const BorderSide(
                            color: Color(0xFF00B24C), // green border
                            width: 2,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: const BorderSide(
                            color: Color(0xFF00B24C),
                            width: 2,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // FETCH BUTTON
                    SizedBox(
                      width: 180,
                      height: 46,
                      child: ElevatedButton(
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
      ),
    );
  }
}
