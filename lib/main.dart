import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pincode_cubit/cubit/post_office_cubit.dart';
import 'package:pincode_cubit/extras/dio_helper_files/dio_helper.dart';

import 'modules/post_office_screen/post_office_screen_page.dart';

void main(){

  WidgetsFlutterBinding.ensureInitialized();

  DioHelper.init();

  runApp( MultiBlocProvider(

      providers: [
        BlocProvider<PostOfficeCubit>(
          create: (context) => PostOfficeCubit(),
        ),



      ], child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PostOfficeScreenPage(),
    );
  }
}
