extension PasswordEx on String {

get isValidPassword{
  final passwordRegex = RegExp(
    r'^(?=.*[A-Z])(?=.*[a-z])(?=.*\d)(?=.*[!@#\$&*~]).{8,}$',
  );
  return passwordRegex.hasMatch(this);

}



}