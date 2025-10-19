


import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pasman/repository/imagerepository/imagerepo.dart';

part 'imageevent.dart';
part 'imagestates.dart';


class ImageBloc extends Bloc<ImageEvent,ImageState>{
  final ImageRepo imageRepo;
  ImageBloc(this.imageRepo):super(ImageState()){
    on<CameraCapture>(_cameracaptur);
    on<GalleryCapture>(_gallerycaptue);
    on<DeleteImage>(_deleteimage);
  }

  _cameracaptur(CameraCapture event,Emitter<ImageState>emit)async{
    final image = await imageRepo.cameraimage();
    emit(state.copyWith(image: image));
  }
  _gallerycaptue (GalleryCapture event,Emitter<ImageState>emit)async{
    final image = await imageRepo.galleryimage();
    emit(state.copyWith(image: image));
  }
  _deleteimage(DeleteImage event,Emitter<ImageState>emit){
    emit(state.copyWith(image:  null));
  }
}