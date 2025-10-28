import 'package:chat/core/resources/color_manger/color_manger.dart';

import 'package:chat/core/services/message_service.dart';
import 'package:chat/core/services/presence_service.dart';
import 'package:chat/core/services/room_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../core/model/user_model.dart';
import '../../core/widgets/custom_text.dart';
import '../../core/widgets/custom_text_form_field.dart';
import 'widgets/receive_message.dart';
import 'widgets/send_message.dart';

class ConversationContact extends StatefulWidget {
  const ConversationContact({super.key});

  @override
  State<ConversationContact> createState() => _ConversationContactState();
}

class _ConversationContactState extends State<ConversationContact> {
  late TextEditingController message;
  late String otherUserId;
  late String senderId;
  late String roomId;
  late String name;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    message = TextEditingController();
    _initData();
  }

  Future<void> _initData() async {
    senderId = await getSenderId();
    roomId = await getRoomId();
    setState(() {});
  }

  Future<String> getRoomId() async {
    return await RoomService.openRoom(senderId, otherUserId);
  }

  Future<String> getSenderId() async {
    return FirebaseAuth.instance.currentUser!.uid;
  }

  @override
  void dispose() {
    super.dispose();
    message.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)?.settings.arguments as UserDm?;
    if (arg != null) {
      otherUserId = arg.id;
      name = arg.name;
    } else {
      throw Exception("No user passed to ConversationContact!");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        titleSpacing: 0,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: Icon(Icons.arrow_back),
        ),
        title: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  textStyle: Theme.of(context).textTheme.bodyMedium,
                ),
                StreamBuilder(
                  stream: PresenceService.getUserStatus(otherUserId),
                  builder: (context, snapshot) {
                    if (!snapshot.hasData || snapshot.data == null) {
                      return const Text(
                        "Loading...",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      );
                    }

                    final data = snapshot.data!;
                    final status = data['status'];
                    final lastSeen = data['lastSeen'];

                    if (status == "online") {
                      return Row(
                        children:  [
                          Icon(Icons.circle, size: 8, color: Colors.green),
                          SizedBox(width: 4),
                          CustomText(text: "Online", textStyle: Theme.of(context).textTheme.displaySmall,),
                        ],
                      );
                    } else {
                      final time = DateTime.tryParse(lastSeen ?? "");
                      final formatted = time != null
                          ? "${time.hour-12}:${time.minute.toString().padLeft(2, '0')}"
                          : "unknown";
                      return Text(
                        "Last seen at $formatted",
                        style: const TextStyle(color: Colors.grey, fontSize: 12),
                      );
                    }
                  },

                ),
              ],
            ),
          ],
        ),
      ),
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder<String>(
                future: getRoomId(),
                builder: (context, snapshotRoom) {
                  if (!snapshotRoom.hasData) {
                    return Center(child: CircularProgressIndicator());
                  }

                  final roomId = snapshotRoom.data!;

                  return StreamBuilder<QuerySnapshot>(
                    stream: MessageServices.getMessages(roomId),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      }
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return Center(
                          child: CustomText(
                            text: "No messages yet...",
                            textStyle: Theme.of(
                              context,
                            ).textTheme.displayMedium,
                          ),
                        );
                      }

                      final messages = snapshot.data!.docs;

                      return ListView.builder(
                        padding: REdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 8.h,
                        ),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final msg =
                              messages[index].data() as Map<String, dynamic>;

                          final text = msg['text'] ?? '';
                          final sender = msg['senderId'] ?? '';
                          final timestamp = msg['timestamp'] as Timestamp?;
                          final dateTime = timestamp?.toDate();
                          final formattedTime = dateTime != null
                              ? DateFormat.jm().format(dateTime)
                              : '';

                          if (sender == senderId) {
                            final messageId = messages[index].id;
                            return SendMessage(
                              onLongPress: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) => SafeArea(
                                    child: Wrap(
                                      children: [
                                        ListTile(
                                          leading: Icon(
                                            Icons.edit,
                                            color: Colors.blue,
                                          ),
                                          title: Text('Edit'),
                                          onTap: () {
                                            Navigator.pop(context);
                                            _showEditDialog(
                                              context,
                                              roomId,
                                              messageId,
                                              text,
                                            );
                                          },
                                        ),
                                        ListTile(
                                          leading: Icon(
                                            Icons.delete,
                                            color: Colors.red,
                                          ),
                                          title: Text('Delete'),
                                          onTap: () async {
                                            Navigator.pop(context);
                                            await MessageServices.deleteMessage(
                                              roomId,
                                              messageId,
                                            );
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              text: text,
                              time: formattedTime,
                            );
                          } else {
                            return ReceiveMessage(
                              text: text,
                              time: formattedTime,
                            );
                          }
                        },
                      );
                    },
                  );
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                border: Border(
                  top: BorderSide(
                    color: ColorManager.grey.withValues(alpha: 0.5),
                    width: 1.w,
                  ),
                ),
                color: Theme.of(context).scaffoldBackgroundColor,
              ),
              child: Padding(
                padding: REdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.attachment_outlined),
                    ),
                    Expanded(
                      child: CustomTextFormField(
                        controller: message,
                        validator: (text) {
                          if (text == null || text.trim().isEmpty) {
                            return 'Message is empty';
                          }
                          return null;
                        },
                        text: 'Type message..',
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        if (!formKey.currentState!.validate()) {
                          return;
                        }
                        String senderId =
                            FirebaseAuth.instance.currentUser!.uid;
                        String roomId = await RoomService.openRoom(
                          senderId,
                          otherUserId,
                        );
                        MessageServices.sendMessage(roomId, senderId, message.text);
                        message.clear();
                      },
                      icon: Icon(Icons.send),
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

  void _showEditDialog(
    BuildContext context,
    String roomId,
    String messageId,
    String oldText,
  ) {
    final controller = TextEditingController(text: oldText);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Edit Message'),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Enter new message...',
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                final newText = controller.text.trim();
                if (newText.isNotEmpty) {
                  await MessageServices.editMessage(roomId, messageId, newText);
                }

                Navigator.pop(context);
              },
              child: Text('Save'),
            ),
          ],
        );
      },
    );
  }
}
