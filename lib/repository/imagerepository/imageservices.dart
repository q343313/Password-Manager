


import 'package:share_plus/share_plus.dart';

abstract class ImageService {
  Future<XFile?>galleryimage();
  Future<XFile?>cameraimage();
}