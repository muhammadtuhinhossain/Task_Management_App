import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/data/models/task_model.dart';
import 'package:task_managment_app/provider/task_provider.dart';
import 'package:task_managment_app/widget/showSnackBar.dart';

import '../data/models/api_response.dart';
import '../data/service/api_caller.dart';
import '../utils/urls.dart';
class TaskCard extends StatefulWidget {
  final TaskModel taskModel;
  final Color cardColors;
  final VoidCallback refreshParent;
  const TaskCard({
    super.key, required this.taskModel, required this.cardColors, required this.refreshParent,
  });

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {

  Future<void> deleteTask() async {
    final taskProvider=context.read<TaskProvider>();
    bool success=await taskProvider.deleteTask(widget.taskModel.id);
    if(success){
      showSnackbar(context, 'Task Status Updated');
    }else{
      showSnackbar(context, taskProvider.errorMessage.toString());
    }
  }

  Future<void> changeStatus(String status) async {
    final taskProvider=context.read<TaskProvider>();
    bool success=await taskProvider.changeTaskStatus(widget.taskModel.id, status);
    if(success){
      Navigator.pop(context);
      showSnackbar(context, 'Task Status Updated');
    }else{
      showSnackbar(context, taskProvider.errorMessage.toString());
    }
  }

    void showChangeStatusDialog(){
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text('Change status'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              onTap: (){
                changeStatus('New');
              },
              title: Text('New'),
              trailing: widget.taskModel.status =='New'? Icon(Icons.done): null,
            ),

            ListTile(
              onTap: (){
                changeStatus('Progress');
              },
              title: Text('Progress'),
              trailing: widget.taskModel.status =='Progress'? Icon(Icons.done): null,
            ),
            ListTile(
              onTap: (){
                changeStatus('Completed');
              },
              title: Text('Completed'),
              trailing: widget.taskModel.status =='Completed'? Icon(Icons.done): null,
            ),
            ListTile(
              onTap: (){
                changeStatus('Cancelled');
              },
              title: Text('Cancelled'),
              trailing: widget.taskModel.status =='Cancelled'? Icon(Icons.done): null,
            ),
          ],
        ),
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        child: ListTile(
          title: Text(widget.taskModel.title,style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 18),),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.taskModel.description),
              Text('Data: ${widget.taskModel.createdDate}',),
              Row(
                children: [
                  Chip(label: Text(widget.taskModel.status,),
                    backgroundColor: widget.cardColors,
                    labelStyle: TextStyle(color: Colors.white),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  Spacer(),
                  IconButton(onPressed: (){
                    showChangeStatusDialog();
                  }, icon: Icon(Icons.edit_note_rounded,color: Colors.green,)),
                  IconButton(onPressed: (){
                    deleteTask();
                  }, icon: Icon(Icons.delete,color: Colors.red,)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}







// import 'package:flutter/material.dart';
// import 'package:task_managment_app/data/models/task_model.dart';
// import 'package:task_managment_app/widget/showSnackBar.dart';
//
// import '../data/models/task_model.dart';
// import '../data/service/api_caller.dart';
// import '../utils/urls.dart';
//
// class TaskCard extends StatefulWidget {
//   final TaskModel taskModel;
//   final Color cardColor;
//   final VoidCallback refreshParent;
//   const TaskCard({
//     super.key, required this.taskModel, required this.cardColor, required this.refreshParent,
//   });
//
//   @override
//   State<TaskCard> createState() => _TaskCardState();
// }
//
// class _TaskCardState extends State<TaskCard> {
//
//   // Future<void> deleteTask()async{
//   //   final response= await ApiCaller.getRequest(URL: Urls.DeleteTaskURL(widget.taskModel.id));
//   //   setState(() {
//   //
//   //   });
//   //   if(response.isSuccess){
//   //     widget.refreshParent();
//   //     showSnackbar(context, 'Task delete');
//   //   }else{
//   //     showSnackbar(context, response.responseData['data']);
//   //   }
//   // }
//   //
//   // Future<void> changeStatus(String status)async{
//   //   final response= await ApiCaller.getRequest(URL: Urls.ChangeStatusURL(widget.taskModel.id, status));
//   //   setState(() {
//   //
//   //   });
//   //   if(response.isSuccess){
//   //     widget.refreshParent();
//   //     Navigator.pop(context);
//   //     showSnackbar(context,'Task status update');
//   //   }else{
//   //    showSnackbar(context, response.responseData['data']);
//   //   }
//   // }
//
//   void showChangeStatusDialog(){
//     showDialog(context: context, builder: (context){
//       return AlertDialog(
//         title: Text('Change status'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // ListTile(
//             //   onTap: (){
//             //     changeStatus('New');
//             //   },
//             //   title: Text('New'),
//             //   trailing: widget.taskModel.status =='New'? Icon(Icons.done): null,
//             // ),
//             //
//             // ListTile(
//             //   onTap: (){
//             //     changeStatus('Progress');
//             //   },
//             //   title: Text('Progress'),
//             //   trailing: widget.taskModel.status =='Progress'? Icon(Icons.done): null,
//             // ),
//             // ListTile(
//             //   onTap: (){
//             //     changeStatus('Completed');
//             //   },
//             //   title: Text('Completed'),
//             //   trailing: widget.taskModel.status =='Completed'? Icon(Icons.done): null,
//             // ),
//             // ListTile(
//             //   onTap: (){
//             //     changeStatus('Cancelled');
//             //   },
//             //   title: Text('Cancelled'),
//             //   trailing: widget.taskModel.status =='Cancelled'? Icon(Icons.done): null,
//             // ),
//
//
//           ],
//         ),
//       );
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(8.0),
//         child: ListTile(
//           title: Text(widget.taskModel.title,
//             style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 18),
//           ),
//           subtitle: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(widget.taskModel.description),
//               Text('Data: ${widget.taskModel.createdDate}'),
//               Row(
//                 children: [
//                   Chip(label: Text(widget.taskModel.status),
//                     backgroundColor: widget.cardColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(15),
//                     ),
//                   ),
//                   Spacer(),
//                   IconButton(onPressed: (){
//                     showChangeStatusDialog();
//                   }, icon: Icon(Icons.edit,color: Colors.green,)),
//                   IconButton(onPressed: (){
//                     deleteTask();
//                   }, icon: Icon(Icons.delete,color: Colors.red,)),
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }