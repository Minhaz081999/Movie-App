import 'network_caller.dart';

NetworkCaller getNetworkCaller (){
  return NetworkCaller(
      headers: () {
        final headers = {'Content-Type': 'application/json'};
        // this is happened during Login button click otherwise not
        // if(AuthController.accessToken != null ){
        //   headers['token'] = '${AuthController.accessToken}' ;
        // }
        return headers;
      },
      onUnauthorize: ()=>{
        // Logout from app, // Clear user data
       // AuthController.clearUserData(),
        // if unAuthorize then move to 'SignIn page '
        // Redirect to the sign in UI
        //CraftyBayApp.navigatorkey.currentState!.pushNamed(SignInScreen.name)


      }
  );
}