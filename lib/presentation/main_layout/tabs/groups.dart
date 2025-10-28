
import 'package:chat/core/resources/route_manger/route_manger.dart';
import 'package:chat/core/services/group_service.dart';
import 'package:chat/presentation/main_layout/tabs/widgets/custom_group.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/model/group_model.dart';
import '../../../core/resources/color_manger/color_manger.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../core/widgets/custom_text.dart';
class Groups extends StatefulWidget {
  const Groups({super.key});

  @override
  State<Groups> createState() => _GroupsState();
}

class _GroupsState extends State<Groups> {
  late String userId;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userId = getUserId();
  }
  String getUserId() {
    return FirebaseAuth.instance.currentUser!.uid;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {

          Navigator.pushNamed(context, RouteManger.createGroup);
        },

        backgroundColor: Colors.transparent,


        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32.r),
            gradient: LinearGradient(
              colors: [ColorManager.purpleB2, ColorManager.purple10],
            ),
          ),
          child: Center(
            child: Icon(Icons.add, color: ColorManager.white),
          ),
        ),
      ),
      extendBodyBehindAppBar: true,

      body: Padding(
        padding: REdgeInsets.all(8.0),
        child: StreamBuilder(stream: GroupServices.getUserGroups(userId), builder: (context, snapshot) {
          if(snapshot.connectionState==ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: ColorManager.purple,),);
          }
          if(snapshot.hasData) {
            final groups = snapshot.data!.docs;
            if(groups.isEmpty) {
              return Center(child: CustomText(text: 'No groups available', textStyle: Theme.of(context).textTheme.displayMedium,),);
            }
            return ListView.separated(
              itemBuilder: (context, index) {
                final groupData = groups[index].data();
                final groupName = groupData['name'] ?? 'No Name';
                final lastMessage=groupData['lastMessage'] ?? '';
                return CustomGroup(
                  time: (groupData['lastMessageTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
                  text: lastMessage,
                  groupName: groupName,
                  onTap: () {
                    final groupDoc = groups[index];
                    final groupModel = GroupModel.fromJson(groupDoc.data());

                        Navigator.pushNamed(context, RouteManger.conversationGroup, arguments: groupModel);
                  },
                );
              },
              itemCount: groups.length,
              separatorBuilder: (context, index) => Divider(height: 1.h, color: ColorManager.grey),
            );
          } else if(snapshot.hasError) {
            return Center(child: CustomText(text: 'Error loading groups', textStyle: Theme.of(context).textTheme.labelMedium,),);
          } else {
            return Center(child: CustomText(text: 'No groups available', textStyle: Theme.of(context).textTheme.labelMedium,),);
          }


        },),
      ),
    );
  }

}
