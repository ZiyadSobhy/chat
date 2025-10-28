import 'package:chat/core/resources/route_manger/route_manger.dart';
import 'package:chat/core/services/room_service.dart';
import 'package:chat/presentation/main_layout/tabs/widgets/custom_contact.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/resources/color_manger/color_manger.dart';
import '../../../core/services/fire_base.dart';
import '../../../core/widgets/custom_text.dart';

class Chat extends StatelessWidget {
  const Chat({super.key});

  @override
  Widget build(BuildContext context) {
    String currentUserId = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Padding(
        padding: REdgeInsets.all(8.0),
        child: StreamBuilder(
          stream: FirebaseServices.getUsers(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: CustomText(
                  text: "Error: ${snapshot.error}",
                  textStyle: Theme.of(context).textTheme.labelMedium,
                ),
              );
            }

            final users = snapshot.data?.docs.map((doc) => doc.data()).toList() ?? [];

            return ListView.separated(
              itemCount: users.length,
              separatorBuilder: (_, __) => Divider(height: 1.h, color: ColorManager.grey),
              itemBuilder: (context, index) {
                final otherUser = users[index];
                final roomId = RoomService.getRoomId(currentUserId, otherUser.id);

                return StreamBuilder<DocumentSnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('room')
                      .doc(roomId)
                      .snapshots(),
                  builder: (context, roomSnapshot) {
                    if (!roomSnapshot.hasData || !roomSnapshot.data!.exists) {
                      return CustomContact(
                        onTap: () async {
                          await RoomService.openRoom(currentUserId, otherUser.id);
                          Navigator.pushNamed(
                            context,
                            RouteManger.conversationContact,
                            arguments: otherUser,
                          );
                        },
                        name: otherUser.name,
                        text: 'No messages yet',
                        time: DateTime.now(),
                      );
                    }

                    final data = roomSnapshot.data!;
                    final lastMessage = data['lastMessage'] ?? '';
                    final timestamp = (data['lastTimestamp'] as Timestamp?)?.toDate();

                    return CustomContact(
                      onTap: () async {
                        await RoomService.openRoom(currentUserId, otherUser.id);
                        Navigator.pushNamed(
                          context,
                          RouteManger.conversationContact,
                          arguments: otherUser,
                        );
                      },
                      name: otherUser.name,
                      text: lastMessage,
                      time: timestamp ?? DateTime.now(),
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
