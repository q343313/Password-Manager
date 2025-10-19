


part of 'imagebloc.dart';

class ImageState extends Equatable{
  final XFile?image;
  ImageState ({
    this.image
});
  ImageState copyWith({XFile?image}){
    return ImageState(image: image);
  }
  @override
  List<Object?>get props => [image];
}