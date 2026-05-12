
class TValidator{
  static String? validateEmail( String? value) {
    if ( value == null || value.isEmpty) {
      return 'Email is required.';
    }

    //Regular expression for email validation
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (!emailRegExp.hasMatch(value)) {
      return 'invalid Email Address.';
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if( value == null || value.isEmpty) {
      return 'Password is required.';
    }
    
    //check for minimum password length
    if(value.length < 6){
      return 'Password must be at least 6 characters';
    }
    
    //check for upper case letters
    if( !value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter';
    }
    
    //check for numbers
    if (!value.contains(RegExp(r'[0-9]'))) {
      return ' Password must contain at least on number.';
    }
    
    //check for special characters
    if(!value.contains(RegExp(r'[!@#$%^&*(),.;{}<>`~]'))) {
      return ' Password must contains at least one special character.';
    }

    return null;
  }
  //Add more custom validation things
}