class Photosmodel {
  String imgSrc;
  String photoName;

  Photosmodel({
    required this.photoName,
    required this.imgSrc,
  });

  static Photosmodel fromAPI2App(Map<String, dynamic> photoMap) {
    return Photosmodel(
        photoName: photoMap["photographer"],
        imgSrc: (photoMap["src"]["portrait"]));
  }
}
