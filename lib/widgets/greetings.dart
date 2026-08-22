import 'package:flutter/material.dart';

class GreetingHeader extends StatelessWidget {
  final String username;
  final String userInitials;
  const GreetingHeader({
    super.key,
    required this.username,
    required this.userInitials,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child:Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, $username 👋',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Ready for an offline Diagnostics scan',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: (){
            //Badme karte hai add
          },
          icon : const Icon(Icons.notifications_none_outlined),
        ),
        CircleAvatar(
          radius:18,
          child:Text(
            userInitials,
            style: TextStyle(
              fontSize:12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}