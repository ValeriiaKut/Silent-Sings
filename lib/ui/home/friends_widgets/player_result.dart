import 'package:flutter/material.dart';

class FriendPlayerResult extends StatelessWidget {
  const FriendPlayerResult({
    super.key,
    required this.name,
    required this.id,
    required this.submitting,
    required this.onSend,
  });

  final String name;
  final String id;
  final bool submitting;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      const Icon(Icons.person_outline, color: Color(0xFFD1C27E)),
      const SizedBox(width: 8),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: const TextStyle(color: Colors.white, fontSize: 12)),
            Text(id, style: const TextStyle(color: Color(0xFFE3D9AA), fontSize: 8)),
          ],
        ),
      ),
      TextButton(
        onPressed: submitting ? null : onSend,
        child: Text(submitting ? 'SENDING...' : 'REQUEST', style: const TextStyle(fontSize: 10)),
      ),
    ],
  );
}
