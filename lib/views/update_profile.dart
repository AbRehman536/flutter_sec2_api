import 'package:flutter/material.dart';
import 'package:flutter_sec2_apis/services/auth.dart';
import 'package:provider/provider.dart';

import '../provider/user_token_provider.dart';

class UpdateProfile extends StatefulWidget {
  const UpdateProfile({super.key});

  @override
  State<UpdateProfile> createState() => _UpdateProfileState();
}

class _UpdateProfileState extends State<UpdateProfile> {
  TextEditingController nameController = TextEditingController();
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    var userProvider = Provider.of<UserTokenProvider>(context);
    return Scaffold(
      appBar:AppBar(
        title: Text("Update Profile"),
      ),
      body: Column(
        children: [
          TextField(controller: nameController,),
          isLoading ? Center(child: CircularProgressIndicator(),)
              :ElevatedButton(onPressed: ()async{
                try{
                  isLoading = true;
                  setState(() {});
                  await AuthServices().updateProfile(
                      token: userProvider.getToken().toString(),
                      name: nameController.text)
                  .then((val)async{
                    await AuthServices().getProfile(
                        token: userProvider.getToken().toString())
                        .then((value){
                          userProvider.setUser(value);
                          isLoading = false;
                          setState(() {});
                          showDialog(context: context, builder: (BuildContext context) {
                            return AlertDialog(
                              content: Text("Update Successfully"),
                              actions: [
                                TextButton(onPressed: (){
                                  Navigator.pop(context);
                                  Navigator.pop(context);
                                }, child: Text("Okay"))
                              ],
                            );
                          }, );
                    });
                  });
                }catch(e){
                  isLoading = false;
                  setState(() {});
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text(e.toString())));
                }
          }, child: Text("Update Profile"))
        ],
      ),
    );
  }
}
