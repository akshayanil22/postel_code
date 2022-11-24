import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pincode_cubit/cubit/post_office_cubit.dart';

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
                                RegExp("^([1-9]{1}[0-9]{5})\$|^[a-z]+\$");
                            if (regExp.hasMatch(value)) {
                              cubit.isEnabled = true;
                            } else {
                              cubit.isEnabled = false;
                            }
                          },
                          controller: cubit.searchController,
                          keyboardType: TextInputType.number,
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
                                if ((int.tryParse(cubit.searchController.text))
                                        .runtimeType ==
                                    int) {
                                  cubit.isPinCode = true;
                                } else {
                                  cubit.isPinCode = false;
                                }
                              }
                            : null,
                        child: const Text('Search'),
                      )
                    ],
                  ),
                  Expanded(
                    child: ListView.separated(
                        itemBuilder: (context, index) => Card(
                              child: ListTile(
                                  title: Text('name'),
                                  subtitle: Text('branchType'),
                                  trailing: Text('district')),
                            ),
                        separatorBuilder: (context, index) => const Divider(),
                        itemCount: 10),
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
