import 'package:flutter/material.dart';

class TasksHeader extends StatelessWidget {
  final String title;

  const TasksHeader({
    super.key, 
    this.title = 'Задачи', 
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 20, left: 16, right: 16),
      child: SizedBox(
        height: 70,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              left: 0,
              child: IconButton(
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(Icons.arrow_back, color: Colors.black, size: 32),
              ),
            ),
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Positioned(
              right: 0,
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.search, color: Colors.black, size: 32),
              ),
            ),
          ],
        ),
      ),
    );
  }
}