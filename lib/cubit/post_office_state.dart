part of 'post_office_cubit.dart';

@immutable
abstract class PostOfficeState {}

class PostOfficeInitial extends PostOfficeState {}
class SearchButtonState extends PostOfficeState {}
class ListPostOfficeState extends PostOfficeState {}
class PostOfficeLoadingState extends PostOfficeState{}
