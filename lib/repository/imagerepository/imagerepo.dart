



import 'package:image_picker/image_picker.dart';
import 'package:pasman/repository/imagerepository/imageservices.dart';

class ImageRepo extends ImageService{
  final _picker = ImagePicker();
  @override
  Future<XFile?> cameraimage()async{
    final XFile?image = await _picker.pickImage(source: ImageSource.camera,imageQuality: 100);
    return image;
  }

  @override
  Future<XFile?> galleryimage()async{
    final XFile?image = await _picker.pickImage(source: ImageSource.gallery,imageQuality: 100);
    return image;
  }
}