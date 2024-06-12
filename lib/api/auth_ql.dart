class AuthQL {
  static const String login = r'''
    mutation($email: String $password: String) {
      login(email: $email, password: $password) {
        success
        token
        errors
      }
    }
  ''';

  static const String me = r'''
    query {
      me{
        id
        firstName
        lastName
        email
        phone
        avatar
      }
    }
  ''';

  static const String register = r'''
    mutation(
      $email: String
      $firstName: String
      $lastName: String
      $gender: Gender
      $password: String
      $phone: String
    ){
      register(
        email: $email
        firstName: $firstName
        lastName: $lastName
        gender: $gender
        password: $password
        phone: $phone
      ){
        success
        errors
        token
      }
    }
  ''';
}
