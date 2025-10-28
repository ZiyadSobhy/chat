import 'package:chat/core/model/group_model.dart';
import 'package:chat/core/services/group_service.dart';
import 'package:chat/presentation/conversation/widgets/receive_message_group.dart';
import 'package:chat/presentation/conversation/widgets/send_message.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/resources/color_manger/color_manger.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../../core/widgets/custom_text.dart';
import '../../core/widgets/custom_text_button.dart';
import '../../core/widgets/custom_text_form_field.dart';

class ConversationGroup extends StatefulWidget {
  const ConversationGroup({super.key});

  @override
  State<ConversationGroup> createState() => _ConversationGroupState();
}

class _ConversationGroupState extends State<ConversationGroup> {
  late TextEditingController message;

  late String groupName;
  late String userId;
  late String groupId;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)?.settings.arguments as GroupModel;
    groupName = arg.name;
    groupId = arg.id;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userId = getUserId();
    message = TextEditingController();
  }

  getUserId() {
    return FirebaseAuth.instance.currentUser!.uid;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    message.dispose();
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
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                gradient: LinearGradient(
                  colors: [ColorManager.purpleB2, ColorManager.purple10],
                ),
              ),
              child: Center(
                child: Padding(
                  padding: REdgeInsets.all(8.0),
                  child: CustomText(
                    textStyle: Theme.of(context).textTheme.labelSmall,
                    text: groupName[0].toUpperCase(),
                  ),
                ),
              ),
            ),
            SizedBox(width: 8.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: groupName,
                  textStyle: Theme.of(context).textTheme.displayLarge,
                ),
                Row(
                  children: [
                    StreamBuilder(
                      stream: GroupServices.getUserGroups(userId),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(
                              color: ColorManager.purple,
                            ),
                          );
                        }
                        if (snapshot.hasData) {
                          final groups = snapshot.data!.docs;
                          final members = groups
                              .where((doc) => doc.id == groupId)
                              .map((doc) => doc.data()['members'] as List)
                              .expand((list) => list)
                              .toSet()
                              .toList();
                          if (groups.isEmpty) {
                            return Center(
                              child: CustomText(
                                text: 'No groups available',
                                textStyle: Theme.of(
                                  context,
                                ).textTheme.bodyMedium,
                              ),
                            );
                          }
                          return CustomText(
                            text: '${members.length} members ',
                            textStyle: Theme.of(
                              context,
                            ).textTheme.headlineSmall,
                          );
                        }
                        return Center(
                          child: CustomText(
                            text: 'No members',
                            textStyle: Theme.of(context).textTheme.labelSmall,
                          ),
                        );
                      },
                    ),
                  ],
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
              child: StreamBuilder(
                stream: GroupServices.getMessages(groupId),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: ColorManager.purple,
                      ),
                    );
                  }
                  if (snapshot.hasData) {
                    final messages = snapshot.data!.docs;
                    if (messages.isEmpty) {
                      return Center(
                        child: CustomText(
                          text: 'No messages yet...',
                          textStyle: Theme.of(context).textTheme.labelSmall,
                        ),
                      );
                    }
                    return ListView.builder(
                      padding: REdgeInsets.all(12),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final messageData = messages[index].data();
                        final messageText = messageData['text'] ?? '';
                        final senderId = messageData['senderId'] ?? '';
                        final senderName =
                            messageData['senderName'] ?? 'Unknown';
                        final timestamp =
                            messageData['timestamp'] as Timestamp?;
                        final time = timestamp != null
                            ? DateTime.fromMillisecondsSinceEpoch(
                                timestamp.millisecondsSinceEpoch,
                              )
                            : DateTime.now();
                        final formattedTime =
                            '${time.hour % 12}:${time.minute.toString().padLeft(2, '0')} ${time.hour >= 12 ? 'PM' : 'AM'}';

                        if (senderId == userId) {
                          final messageId = messages[index].id;
                          return SendMessage(
                            onLongPress: () {
                              showModalBottomSheet(
                                context: context,
                                builder: (context) {
                                  return Wrap(
                                    children: [
                                      ListTile(
                                        leading: Icon(Icons.edit),
                                        title: CustomText(
                                          text: 'Edit Message',
                                          textStyle: Theme.of(
                                            context,
                                          ).textTheme.bodyMedium,
                                        ),
                                        onTap: () {
                                          _showDialog(senderId, messageId, messageText);

                                        },
                                      ),
                                      ListTile(
                                        leading: Icon(Icons.delete),
                                        title: CustomText(
                                          text: 'Delete Message',
                                          textStyle: Theme.of(
                                            context,
                                          ).textTheme.bodyMedium,
                                        ),
                                        onTap: () {
                                          GroupServices.deleteMessage(
                                            groupId,
                                            messageId,
                                          );
                                          Navigator.pop(context);
                                        },
                                      ),
                                    ],
                                  );
                                },
                              );
                            },
                            text: messageText,
                            time: formattedTime,
                          );
                        } else {
                          return ReceiveMessageGroup(
                            text: messageText,
                            name: senderName,
                            time: formattedTime,
                          );
                        }
                      },
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: CustomText(
                        text: 'Error loading messages',
                        textStyle: Theme.of(context).textTheme.labelMedium,
                      ),
                    );
                  } else {
                    return Center(
                      child: CustomText(
                        text: 'No messages yet...',
                        textStyle: Theme.of(context).textTheme.labelSmall,
                      ),
                    );
                  }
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

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a message';
                          }
                          return null;
                        },
                        text: 'Type message..',
                        color: ColorManager.purple,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) {
                          return;
                        }
                        GroupServices.sendMessage(groupId, userId, message.text);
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

  void _showDialog(String senderId, String messageId, String newMessage) {
    showDialog(
      context: context,
      builder: (context) {
        TextEditingController controller = TextEditingController(text: newMessage);
        return AlertDialog(
          title: CustomText(
            text: 'edit',
            textStyle: Theme.of(context).textTheme.bodyMedium,
          ),
          content: CustomTextFormField(
            text: 'enter new message',
            controller: controller,

          ),


          actions: [
            CustomTextButton(text: 'Cancel',onPressed: (){

              Navigator.pop(context);

            },textStyle: Theme.of(context).textTheme.displaySmall,),
            CustomTextButton(text: 'Save',textStyle: Theme.of(context).textTheme.displaySmall,
            onPressed: (){
              if(controller.text.isNotEmpty){
                GroupServices.editMessage(groupId, messageId, controller.text);
                Navigator.pop(context);

              }
              },
            ),


          ],
        );
      },
    );
  }
}
