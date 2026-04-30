import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:task_managment_app/controller/auth_controller.dart';
import 'package:task_managment_app/data/models/user_model.dart';
import 'package:task_managment_app/widget/tm_appBar.dart';

import '../data/models/api_response.dart';
import '../data/service/api_caller.dart';
import '../utils/urls.dart';
import 'main_nav_screen.dart';
class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    UserModel user=AuthController.userModel!;

    _emailController.text=user.email;
    _firstNameController.text=user.firstName;
    _lastNameController.text=user.lastName;
    _mobileController.text=user.mobile;
  }

  final ImagePicker _imagePicker= ImagePicker();
  XFile ? _selectedImage;

  Future<void>pickImage()async{
    final XFile ? image=await _imagePicker.pickImage(source: ImageSource.gallery);
    if(image !=null){
      _selectedImage= image;
      setState(() {

      });
    }
  }

  Future<void> updateProfile() async {
    Map<String, dynamic> requestBody={
      "email":_emailController.text,
      "firstName":_firstNameController.text,
      "lastName":_lastNameController.text,
      "mobile":_mobileController.text,
    };
    if(_passwordController.text.isNotEmpty){
      requestBody['password']=_passwordController.text;
    }
    setState(() {
      isLoading=true;
    });
    final ApiResponse response=await ApiCaller.postRequest(
      URL: Urls.ProfileUpdateURL,
      body: requestBody,
    );
    setState(() {
      isLoading=false;
    });

    if(response.isSuccess){
      UserModel model=UserModel(
          id: AuthController.userModel!.id,
          email: _emailController.text,
          firstName: _firstNameController.text,
          lastName: _lastNameController.text,
          mobile: _mobileController.text,
          photo: '',
      );
      AuthController.updateUserData(model);
      setState(() {

      });
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Profile updated success...'))
      );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response.responseData['data']))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TmAppbar(),
      body:Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Text(
              'Update Task',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 10),

            InkWell(
              onTap: (){
                pickImage();
              },
              child: Container(
                height: 50,
                width: double.maxFinite,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Row(
                  children: [
                    Container(
                      child: Text('Photo',style: TextStyle(color: Colors.white),),
                      height: 50,
                      width: 80,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          bottomLeft: Radius.circular(10),
                        )
                      ),
                    ),
                    SizedBox(width: 5,),
                    Expanded(
                      child: Text(_selectedImage?.name.toString()??'',
                        style: TextStyle(
                          overflow: TextOverflow.ellipsis
                        ),
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 10),
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(hintText: 'Email'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter your Email';
                } else {
                  return null;
                }
              },
            ),

            SizedBox(height: 10),
            TextFormField(
              controller: _firstNameController,
              decoration: InputDecoration(hintText: 'First Name'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter your first name';
                } else {
                  return null;
                }
              },
            ),

            SizedBox(height: 10),
            TextFormField(
              controller: _lastNameController,
              decoration: InputDecoration(hintText: 'Last Name'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter your last name';
                } else {
                  return null;
                }
              },
            ),

            SizedBox(height: 10),
            TextFormField(
              controller: _mobileController,
              decoration: InputDecoration(hintText: 'Mobile'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please Enter your mobile';
                } else if (value.length != 11) {
                  return 'Please currect phone mobile';
                }
              },
            ),

            SizedBox(height: 10),
            TextFormField(
              controller: _passwordController,
              decoration: InputDecoration(hintText: 'Password'),
            ),
            SizedBox(height: 20),

            isLoading
                ? Center(child: CircularProgressIndicator())
                : FilledButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  updateProfile();
                }
              },
              child: Icon(Icons.arrow_circle_right_outlined),
            ),
          ],
              ),
        ),
      ),
    );
  }
}
