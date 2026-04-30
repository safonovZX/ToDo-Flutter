import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/user_dashboard/data/models/action_item_model.dart';
class ActionCard extends StatelessWidget {
  final ActionItemModel item;
  const ActionCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(radius: 25, backgroundImage: NetworkImage(item.userAvatar)),
              Positioned(
                left: 0, top: 0,
                child: Container(
                  width: 12, height: 12,
                  decoration: BoxDecoration(
                    color: item.isActive ? Colors.green : Colors.orange,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(item.role, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const SizedBox(height: 4),
                Text(item.taskTitle, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                Text(item.timeAgo, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
          Container(
            width: 45, height: 45,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blue.shade100, width: 3),
            ),
            alignment: Alignment.center,
            child: Text('${item.progress}%', style: const TextStyle(fontSize: 10, color: Colors.blue, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}