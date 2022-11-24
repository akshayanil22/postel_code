import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

import '../models/postoffice_model.dart';

part 'post_office_state.dart';

class PostOfficeCubit extends Cubit<PostOfficeState> {
  PostOfficeCubit() : super(PostOfficeInitial());

  static PostOfficeCubit get(context) => BlocProvider.of(context);

  void initApp({required BuildContext context}){


  }

  List<PostOffice> postOfficeList = [];
  final TextEditingController searchController = TextEditingController();
  bool isEnabled = false;
  bool? isPinCode;

}
