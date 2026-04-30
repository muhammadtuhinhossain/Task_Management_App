import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/provider/task_provider.dart';
import 'package:task_managment_app/screens/main_nav_screen.dart';

import '../data/models/api_response.dart';
import '../data/service/api_caller.dart';
import '../utils/urls.dart';
import '../widget/screen_background.dart';
import '../widget/tm_appBar.dart';

class AddNewTask extends StatefulWidget {
  const AddNewTask({super.key});

  @override
  State<AddNewTask> createState() => _AddNewTaskState();
}

class _AddNewTaskState extends State<AddNewTask> {
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  bool isLoading = false;

  Future<void> addNewTask()async{
   final taskProvider=context.read<TaskProvider>();
   final bool success=await taskProvider.addTask(titleController.text, descriptionController.text);
    if(success){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Task added..!'))
      );
      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>MainNavScreen()), (predicate)=>false);
    }else{
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(taskProvider.errorMessage.toString()))
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TmAppbar(),
        body: ScreenBackground(child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text('New Task',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: titleController,
                  decoration: InputDecoration(hintText: 'Title'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter your title';
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: descriptionController,
                  decoration: InputDecoration(hintText: 'Description'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please Enter your description';
                    } else {
                      return null;
                    }
                  },
                  maxLines: 6,
                ),
            
                SizedBox(height: 20),
            
                Consumer<TaskProvider>(
                  builder: (context, taskProvider,_) {
                    return taskProvider.isLoading
                        ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12.0),
                          child: Center(child: CircularProgressIndicator()),
                        )
                        : FilledButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          addNewTask();
                        }
                      },
                      child: Icon(Icons.arrow_circle_right_outlined),
                    );
                  }
                ),
              ],
            ),
          ),
        ),
      )),
    );
  }
}
