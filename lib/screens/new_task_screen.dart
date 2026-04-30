import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/data/models/task_status_count.dart';
import 'package:task_managment_app/provider/task_provider.dart';
import 'package:task_managment_app/widget/task_count_by_status.dart';
import 'package:task_managment_app/widget/tm_appBar.dart';

import '../data/models/api_response.dart';
import '../data/models/task_model.dart';
import '../data/service/api_caller.dart';
import '../utils/urls.dart';
import '../widget/task_card.dart';
import 'add_new_task.dart';
import 'main_nav_screen.dart';
class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.microtask((){
      final provider=Provider.of<TaskProvider>(context, listen: false);
      provider.fetchTaskCounts();
      provider.fetchTaskByStatus('New');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TmAppbar(),
      body: Consumer<TaskProvider>(
        builder: (context,taskProvider,_) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 90,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                      itemCount: taskProvider.taskStatusCounts.length,
                      itemBuilder: (context, index){
                      print(taskProvider.taskStatusCounts[index]);
                      return TaskCountByStatus(
                          title: taskProvider.taskStatusCounts[index].status,
                          count: taskProvider.taskStatusCounts[index].count,
                      );
                      },
                      separatorBuilder: (context, index){
                      return SizedBox(height: 10,);
                      },

                  ),
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: taskProvider.newTask.length,
                  itemBuilder: (context, index){
                  return TaskCard(taskModel: taskProvider.newTask[index], cardColors: Colors.blue, refreshParent: () {
                  },);
                  },
                  separatorBuilder: (context, index){
                    return SizedBox(height: 10,);
                  },

                ),
              ),
            ],
          );
        }
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>AddNewTask()));
      },child: Icon(Icons.add),),
    );
  }
}

