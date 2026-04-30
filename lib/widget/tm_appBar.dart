import 'package:flutter/material.dart';
import 'package:task_managment_app/controller/auth_controller.dart';
import 'package:task_managment_app/screens/login_screen.dart';
import 'package:task_managment_app/screens/update_profile_screen.dart';

class TmAppbar extends StatelessWidget implements PreferredSize{
  const TmAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final profilePic= AuthController.userModel!.photo;
    return AppBar(
      backgroundColor: Colors.green,
      automaticallyImplyLeading: false,
      title: InkWell(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>UpdateProfileScreen()));
        },
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,

              backgroundImage: (profilePic != null && profilePic.isNotEmpty)
                  ? NetworkImage(profilePic)
                  : NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSQWf74a86i0k0z--ZFKs0Ru4ebMITgtgevYg&s'),
              onBackgroundImageError: (_, __) {
                print("Image load failed");
              },
              // backgroundImage: NetworkImage(
              //   profilePic
              // ),

            ),
            SizedBox(width: 10,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${AuthController.userModel!.firstName} ${AuthController.userModel!.lastName}',
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Colors.white)),
                Text(AuthController.userModel!.email,
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Colors.white)),
              ],
            ),
          ],
        ),
      ),
      actions: [
        IconButton(onPressed: ()async{
          await AuthController.cleanUserData();
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>LoginScreen()), (predicate)=>false);
        }, icon: Icon(Icons.logout,color: Colors.white,)),
      ],
    );
  }

  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
