import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:pincode_cubit/api_management/postoffice_api.dart';

import '../models/postoffice_model.dart';

part 'post_office_state.dart';

class PostOfficeCubit extends Cubit<PostOfficeState> {
  PostOfficeCubit() : super(PostOfficeInitial());

  static PostOfficeCubit get(context) => BlocProvider.of(context);

  void initApp({required BuildContext context}) {}

  List<PostOffice> postOfficeList = [];
  final TextEditingController searchController = TextEditingController();
  bool isEnabled = false;
  bool? isPinCode;

  changeButtonState({required bool isButtonEnabled}) {
    isEnabled = isButtonEnabled;

    emit(SearchButtonState());
  }

  Future searchPostOffice() async {
    emit(PostOfficeLoadingState());
    int pincode = int.tryParse(searchController.text) ?? 0;

    if (pincode == 0) {
      await PostOfficeManagement.getPostofficeByPlace(
              place: searchController.text)
          .then((value) {
        print(value.data);
        if (value.statusCode == 200) {
          var msg = List<PostOfficeList>.from(
              value.data.map((x) => PostOfficeList.fromMap(x)));

          if (msg.isNotEmpty) {
            postOfficeList = msg.first.postOffice;
          }
        }
      }).onError((error, stackTrace) {
        print(error);
      });
    } else {
      await PostOfficeManagement.getPostofficeByPincode(
              pincode: pincode.toString())
          .then((value) {
        print(value.data);
        if (value.statusCode == 200) {
          var msg = List<PostOfficeList>.from(
              value.data.map((x) => PostOfficeList.fromMap(x)));

          if (msg.isNotEmpty) {
            postOfficeList = msg.first.postOffice;
          }
        }
      }).onError((error, stackTrace) {
        print(error);
      });
    }

    emit(ListPostOfficeState());
  }
}
