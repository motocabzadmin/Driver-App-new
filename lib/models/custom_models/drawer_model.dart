class DrawerModel {
  String icon;
  String title;
  bool isSelected;
  String screen;

  DrawerModel(
      {required this.icon,
      required this.title,
      this.isSelected = false,
      required this.screen});
}
