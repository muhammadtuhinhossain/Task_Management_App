
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/data/models/task_model.dart';
import 'package:task_managment_app/widget/task_card.dart';

import '../data/models/api_response.dart';
import '../data/service/api_caller.dart';
import '../provider/task_provider.dart';
import '../utils/urls.dart';
import '../widget/tm_appBar.dart';

class CancelledTaskScreen extends StatefulWidget {
  const CancelledTaskScreen({super.key});

  @override
  State<CancelledTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<CancelledTaskScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask((){
      final provider=Provider.of<TaskProvider>(context, listen: false);
      provider.fetchTaskByStatus('Cancelled');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TmAppbar(),
      body: Consumer<TaskProvider>(
        builder: (context,taskProvider,_) {
          return ListView.separated(
            itemCount: taskProvider.cancelledTask.length,
            itemBuilder: (context ,index){
              return TaskCard(taskModel: taskProvider.cancelledTask[index],
                  cardColors: Colors.red,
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
