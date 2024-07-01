class InfoMutationUpdateQL {
  static const updateActivityReward = '''

  ''';
}

class InfoMutationCreateQL {
  static const createActivityReward = r'''
    mutation($description: String, $name: String, $time: String) {
      createActivityReward(translations: {mn: {description: $description, name: $name, time: $time}}) {
        errors
        message
        success
      }
    }
  ''';
}
