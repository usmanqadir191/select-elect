import 'package:select_elect/utils/extra_function.dart';

class BallotResultModel {
  String heading;
  List<String> image;
  bool isOpen;
  BallotResultModel(
      {required this.heading, required this.image, required this.isOpen});
}

List<BallotResultModel> resultList = [
  BallotResultModel(
      heading: "President of the United States",
      image: resultImage,
      isOpen: false),
  BallotResultModel(
      heading: "Vice President of the United States",
      image: resultImage,
      isOpen: false),
  BallotResultModel(heading: "U.S Senator ", image: resultImage, isOpen: false),
];
