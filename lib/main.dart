import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task_managment_app/provider/auth_provider.dart';
import 'package:task_managment_app/provider/navigatin_provider.dart';
import 'package:task_managment_app/provider/task_provider.dart';

import 'app.dart';
import 'controller/auth_controller.dart';

Future<void> main() async {
  runApp(
      MultiProvider(providers: [
        ChangeNotifierProvider(create: (_)=>AuthProvider()),
        ChangeNotifierProvider(create: (_)=>TaskProvider()),
        ChangeNotifierProvider(create: (_)=>NavigationProvider()),
      ],
      child: const TaskManagerApp()));
}