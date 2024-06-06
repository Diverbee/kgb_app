class SVDrawerModel {
  String? title;
  String? image;

  SVDrawerModel({this.image, this.title});
}

List<SVDrawerModel> getDrawerOptions() {
  List<SVDrawerModel> list = [];

  list.add(SVDrawerModel(image: 'assets/Icons/Ic_Home.png', title: 'Нүүр'));
  list.add(SVDrawerModel(image: 'assets/Icons/Ic_Chat.png', title: 'Хичээл'));
  list.add(SVDrawerModel(image: 'assets/Icons/ic_rate.png', title: 'Мэдээ'));
  list.add(SVDrawerModel(
      image: 'assets/Icons/Ic_Bookmark.png', title: 'Хэлэлцүүлэг'));
  // list.add(SVDrawerModel(image: 'assets/Icons/ic_rate.png', title: 'Rate app'));
  // list.add(
  //     SVDrawerModel(image: 'assets/Icons/ic_contact.png', title: 'Contact us'));
  // list.add(
  //     SVDrawerModel(image: 'assets/Icons/ic_setting.png', title: 'Settings'));
  // list.add(SVDrawerModel(
  //     image: 'assets/Icons/ic_policy.png', title: 'Privacy & Policy'));

  return list;
}
