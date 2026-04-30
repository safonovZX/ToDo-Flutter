import 'package:flutter/material.dart';

class DBHeader extends StatelessWidget {
  const DBHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // left side, todo add user name, icon, etc
          const Text(
            'Привет, Арсений',
            style: TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: Colors.black
            ),
          ),
      
          // right side, todo add notifications, settings, etc
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.notifications, color: Colors.black, size: 28),
                ),
              ],
            ),
          )
      
        ],
      ),
    );
  }
}