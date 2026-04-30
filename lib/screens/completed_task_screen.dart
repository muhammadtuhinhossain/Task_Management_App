
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/data/models/task_model.dart';
import 'package:task_managment_app/widget/task_card.dart';

import '../data/models/api_response.dart';
import '../data/service/api_caller.dart';
import '../provider/task_provider.dart';
import '../utils/urls.dart';
import '../widget/tm_appBar.dart';

class CompletedTaskScreen extends StatefulWidget {
  const CompletedTaskScreen({super.key});

  @override
  State<CompletedTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<CompletedTaskScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask((){
      final provider=Provider.of<TaskProvider>(context, listen: false);
      provider.fetchTaskByStatus('Completed');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TmAppbar(),
      body: Consumer<TaskProvider>(
        builder: (context, taskProvider,_) {
          return ListView.separated(
            itemCount: taskProvider.completedTask.length,
            itemBuilder: (context ,index){
              return TaskCard(taskModel: taskProvider.completedTask[index],
                  cardColors: Colors.green,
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
