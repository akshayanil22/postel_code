import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pincode_cubit/cubit/post_office_cubit.dart';

import '../../models/postoffice_model.dart';

class PostOfficeScreenPage extends StatelessWidget {
  const PostOfficeScreenPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PostOfficeCubit()..initApp(context: context),
      child: BlocConsumer<PostOfficeCubit, PostOfficeState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        builder: (context, state) {
          var cubit = PostOfficeCubit.get(context);
          return Scaffold(
              body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: (value) {
                            RegExp regExp =
                                RegExp("^([1-9]{1}[0-9]{5})\$|^[a-zA-Z]+\$");

                            cubit.changeButtonState(isButtonEnabled: regExp.hasMatch(value));

                            // if (regExp.hasMatch(value)) {
                            //  cubit.changeButtonState(isButtonEnabled: true);
                            // } else {
                            //   cubit.changeButtonState(isButtonEnabled: false);
                            // }
                          },
                          controller: cubit.searchController,
                          keyboardType: TextInputType.text,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            hintText: 'Enter PinCode',
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      ElevatedButton(
                        onPressed: cubit.isEnabled
                            ? () {

                          cubit.searchPostOffice();
                              }
                            : null,
                        child: const Text('Search'),
                      )
                    ],
                  ),
                  Expanded(
                    child: (state is PostOfficeLoadingState)?const Center(child: CircularProgressIndicator(),) :ListView.separated(
                        itemBuilder: (context, index) {
                     PostOffice postOff=     cubit.postOfficeList[index];

                          return Card(
                              child: ListTile(
                                  title: Text(postOff.name),
                                  subtitle: Text(postOff.pincode),
                                  trailing: Text(postOff.district)),
                            );
                        },
                        separatorBuilder: (context, index) => const Divider(),
                        itemCount: cubit.postOfficeList.length),
                  ),
                ],
              ),
            ),
          ));
        },
      ),
    );
  }
}
