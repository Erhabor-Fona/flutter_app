

import '../dataProvider/model/request/sign_in_body.dart';
import '../dataProvider/model/request/sign_up_body.dart';

import '../dataProvider/model/response/main_response_model.dart';

abstract class DataManagerImp {
  Future<MainResponseModel> signIn(SignInBody signInBody);

  Future<MainResponseModel> signUp(SignUpBody signUpBody);


}
