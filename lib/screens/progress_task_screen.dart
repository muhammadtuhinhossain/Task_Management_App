
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/data/models/task_model.dart';
import 'package:task_managment_app/widget/task_card.dart';

import '../data/models/api_response.dart';
import '../data/service/api_caller.dart';
import '../provider/task_provider.dart';
import '../utils/urls.dart';
import '../widget/tm_appBar.dart';

class ProgressTaskScreen extends StatefulWidget {
  const ProgressTaskScreen({super.key});

  @override
  State<ProgressTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<ProgressTaskScreen> {

  @override
  void initState() {
    // TODO: implement initState
    Future.microtask((){
      final provider=Provider.of<TaskProvider>(context, listen: false);
      provider.fetchTaskByStatus('Progress');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TmAppbar(),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider,_) {
          return ListView.separated(
            itemCount: taskProvider.progressTask.length,
              itemBuilder: (context ,index){
              return TaskCard(taskModel: taskProvider.progressTask[index],
                  cardColors: Colors.purple,
                  refreshParent: (){

                  }
              );
              },
              separatorBuilder: (context, index){
              return SizedBox(height: 10,);
              },
          );
        }
      ),
    );
  }
}
