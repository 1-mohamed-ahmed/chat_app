class FirebaseErrorModel {
  final String? code;
  final String ?message;
  const FirebaseErrorModel({this.code, required this.message});
  
  factory FirebaseErrorModel.fromUnknown({String? errorMessage}) {
    return FirebaseErrorModel(
      code: 'unknown-error',
      message: errorMessage ?? "UnExpected Error",
    );
  }


}
