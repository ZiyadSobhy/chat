
import 'package:chat/core/resources/color_manger/color_manger.dart';

import 'package:chat/core/services/fire_base.dart';
import 'package:chat/core/services/group_service.dart';
import 'package:chat/presentation/conversation/create_group/widgets/add_user.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_text_form_field.dart';

class CreateGroup extends StatefulWidget {
  const CreateGroup({super.key});

  @override
  State<CreateGroup> createState() => _CreateGroupState();
}

class _CreateGroupState extends State<CreateGroup> {
  List<String> selectedUsers = [];
  late TextEditingController groupNameController;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late String userId;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    groupNameController = TextEditingController();
    userId = getUserId();
  }

   getUserId()  {
    return FirebaseAuth.instance.currentUser!.uid;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    groupNameController.dispose();
  }

  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,


      appBar: AppBar(

        leading:  InkWell(
            onTap: (){
              Navigator.pop(context);

            },
            child: Icon(Icons.arrow_back)),
        title: CustomText(
          text: 'New Group',
          textStyle: Theme.of(context).textTheme.labelLarge,
        ),
      ),
      body: Form(
        key: formKey,

        child: Padding(
          padding: REdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              Padding(
                padding: EdgeInsets.only(left: 8),
                child: CustomText(
                  text: 'Group Name',
                  textStyle: Theme.of(context).textTheme.titleMedium,

                ),
              ),
              SizedBox(height: 8.h),
              CustomTextFormField(
                controller: groupNameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Group Name is required';
                  }
                  return null;
                },
                text: 'Enter Group Name',
                color: ColorManager.grey,
              ),
              SizedBox(height: 16.h),

              Padding(
                padding: EdgeInsets.only(left: 8),
                child: CustomText(
                  text: 'Add Members',
                  textStyle: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              SizedBox(height: 8.h),
              Expanded(
                child: StreamBuilder(
                  stream: FirebaseServices.getUsers(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(
                        child: CustomText(
                          text: 'Something went wrong',
                          textStyle: Theme.of(context).textTheme.labelMedium,
                          color: ColorManager.black,
                        ),
                      );
                    } else if (!snapshot.hasData ||
                        snapshot.data!.docs.isEmpty) {
                      return Center(
                        child: CustomText(
                          text: 'No Users Found',
                          textStyle: Theme.of(context).textTheme.titleMedium,

                        ),
                      );
                    }
                    final users = snapshot.data!.docs;
                    return ListView.builder(
                      itemBuilder: (context, index) {
                        final user = users[index];
                        final userId = user.id;
                        final isSelected = selectedUsers.contains(userId);
                        return AddUser(
                          name: user['name'],
                          email: user['email'],
                          value: isSelected,
                          onChanged: (onChanged) {
                            setState(() {
                              if (onChanged == true) {
                                selectedUsers.add(userId);


                              } else {
                                selectedUsers.remove(userId);
                              }
                              counter = selectedUsers.length;
                            });
                          },
                        );
                      },
                      itemCount: users.length,
                    );
                  },
                ),
              ),
              SizedBox(height: 16.h),
              Padding(
                padding: REdgeInsets.only(left: 8.0),
                child: CustomText(
                  text: '$counter member selected: ',
                  textStyle: Theme.of(context).textTheme.displayMedium,

                ),
              ),
              SizedBox(height: 16.h),
              CustomElevatedButton(

                onPressed: () async {
                  if (!formKey.currentState!.validate()) {
                    return;
                  }
                  if (selectedUsers.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        duration: Duration(seconds: 2),
                        content: CustomText(
                          text: 'Please select at least one member',
                        ),
                      ),
                    );
                    return;
                  } else {
                    await GroupServices.createGroup(
                      groupNameController.text,
                      selectedUsers,
                      userId,
                    );

                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  }
                },
                widget: CustomText(
                  text: 'Create Group',
                  textStyle: Theme.of(context).textTheme.headlineLarge,

                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
