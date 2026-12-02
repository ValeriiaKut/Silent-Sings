import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class FriendRequestRow extends StatelessWidget {
  const FriendRequestRow({
    super.key,
    required this.request,
    required this.currentUserId,
    required this.submitting,
    required this.incoming,
    required this.accepted,
    this.onGift,
    required this.onAccept,
    required this.onDecline,
  });

  final QueryDocumentSnapshot<Map<String, dynamic>> request;
  final String currentUserId;
  final bool submitting;
  final bool incoming;
  final bool accepted;
  final void Function(String friendId)? onGift;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    final data = request.data();
    final isSender = data['senderId'] == currentUserId;
    final name = isSender ? data['recipientName'] : data['senderName'];
    final id = isSender ? data['recipientId'] : data['senderId'];
    final friendId = id as String? ?? '';
    final displayName = (name as String?)?.isNotEmpty == true
        ? name as String
        : 'Player';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.person_outline, color: Color(0xFFD1C27E)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(displayName, style: const TextStyle(color: Colors.white, fontSize: 11)),
                Text(friendId, style: const TextStyle(color: Color(0xFFE3D9AA), fontSize: 8)),
              ],
            ),
          ),
          if (accepted)
            StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance
                  .collection('users')
                  .doc(currentUserId)
                  .collection('dailyGifts')
                  .doc(friendId)
                  .snapshots(),
              builder: (context, snapshot) {
                final lastSent = snapshot.data?.data()?['lastSentAt'];
                final ready = lastSent is! Timestamp ||
                    DateTime.now().difference(lastSent.toDate()) >=
                        const Duration(days: 1);
                return TextButton(
                  onPressed: submitting || !ready || onGift == null || friendId.isEmpty
                      ? null
                      : () => onGift!(friendId),
                  child: Text(
                    ready ? 'GIFT 10' : 'SENT',
                    style: const TextStyle(fontSize: 8),
                  ),
                );
              },
            )
          else if (incoming) ...[
            TextButton(
              onPressed: submitting ? null : onAccept,
              child: const Text('ACCEPT', style: TextStyle(fontSize: 8)),
            ),
            TextButton(
              onPressed: submitting ? null : onDecline,
              child: const Text('DECLINE', style: TextStyle(fontSize: 8)),
            ),
          ] else
            const Text('PENDING', style: TextStyle(color: Color(0xFFE3D9AA), fontSize: 8)),
        ],
      ),
    );
  }
}
