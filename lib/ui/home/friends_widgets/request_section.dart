import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:handle_hero/ui/home/friends_widgets/request_row.dart';
import 'package:handle_hero/widgets/treasure_ui.dart';

class FriendRequestSection extends StatelessWidget {
  const FriendRequestSection({
    super.key,
    required this.title,
    required this.emptyText,
    required this.requests,
    required this.currentUserId,
    required this.submitting,
    required this.onAccept,
    required this.onDecline,
    required this.incoming,
    this.accepted = false,
    this.onGift,
  });

  final String title;
  final String emptyText;
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> requests;
  final String currentUserId;
  final bool submitting;
  final void Function(QueryDocumentSnapshot<Map<String, dynamic>>) onAccept;
  final void Function(QueryDocumentSnapshot<Map<String, dynamic>>) onDecline;
  final bool incoming;
  final bool accepted;
  final void Function(String friendId)? onGift;

  @override
  Widget build(BuildContext context) => TreasureWindow(
    title: title,
    child: requests.isEmpty
        ? Text(emptyText, style: const TextStyle(color: Color(0xFFE3D9AA), fontSize: 11))
        : Column(
            children: [
              for (final request in requests)
                FriendRequestRow(
                  request: request,
                  currentUserId: currentUserId,
                  submitting: submitting,
                  incoming: incoming,
                  accepted: accepted,
                  onGift: onGift,
                  onAccept: () => onAccept(request),
                  onDecline: () => onDecline(request),
                ),
            ],
          ),
  );
}
