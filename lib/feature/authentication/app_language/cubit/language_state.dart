part of 'language_cubit.dart';

@immutable
class LanguageappgeState extends Equatable {
  const LanguageappgeState();

  @override
  List<Object> get props => [];
}

class LanguagechangeInitial extends LanguageappgeState {}

class Languagechange extends LanguageappgeState {
  final String languagecode;

  const Languagechange({required this.languagecode});
  @override
  List<Object> get props => [languagecode];
}
