import 'package:flutter/material.dart';
import '../models/user_model.dart';

class UserInfoCard extends StatelessWidget {
  final User user;

  const UserInfoCard({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(
      color: Colors.white,
      fontSize: 16,
      fontWeight: FontWeight.w500,
    );

    const valueStyle = TextStyle(
      color: Color(0xFFFFE066),
      fontSize: 16,
      fontWeight: FontWeight.w500,
    );

    return Center(
      child: Container(
        width: 1200,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),

        decoration: BoxDecoration(
          color: const Color(0xFF24A342),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                width: 600,
                height: 600,
                child: Image.network(
                  user.profileImage,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 20), // Reduced gap slightly to fit text better
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 80,
                            child: Text('Name', style: labelStyle),
                          ),
                          const Text(': ', style: labelStyle),
                          Expanded(
                            child: Text(
                              user.name,
                              style: valueStyle,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // User ID
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 80,
                            child: Text('User ID', style: labelStyle),
                          ),
                          const Text(': ', style: labelStyle),
                          Expanded(
                            child: Text(
                              user.userId.toString(),
                              style: valueStyle,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Age
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 80,
                            child: Text('Age', style: labelStyle),
                          ),
                          const Text(': ', style: labelStyle),
                          Expanded(
                            child: Text(
                              user.age.toString(),
                              style: valueStyle,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Profession
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          SizedBox(
                            width: 80,
                            child: Text('Profession', style: labelStyle),
                          ),
                          const Text(': ', style: labelStyle),
                          Expanded(
                            child: Text(
                              user.profession,
                              style: valueStyle,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}