import 'package:flutter/material.dart';

class InfoWidget extends StatelessWidget {
  final String textInfoBar = 'Рабочий день';

  const InfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          width: constraints.maxWidth * 0.9,
          height: 160,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF0DA6C2),
            borderRadius: BorderRadius.circular(37.67),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      textInfoBar,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                const SizedBox(height: 8),
                const Text(
                  '2/10',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 1),
                const Text(
                  'Задачи сегодня',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                )
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.play_arrow_rounded
                      , color: Colors.white, size: 48
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.pause_rounded
                      , color: Colors.white, size: 48
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.stop_rounded
                      , color: Colors.white, size: 48
                    ),
                  ],
                )
              ],
            )
              ])

          ),
        );
      }
    );
  }
}