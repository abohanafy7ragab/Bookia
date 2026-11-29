import 'package:bloc/bloc.dart';
import 'package:bookia/features/home/data/models/slider_images.dart';
import 'package:bookia/features/home/data/repo/home_repo.dart';
import 'package:meta/meta.dart';

part 'slider_state.dart';

class SliderCubit extends Cubit<SliderState> {
  SliderCubit() : super(SliderInitial());
  Future<void> getSlider() async {
    emit(SliderLaoding());
    try {
      final data = await HomeRepo.slider();
      if (data is List<SliderItem>?) {
        emit(SliderSuccess(images: data));
      } else {
        emit(SliderError());
      }
    } catch (e) {
      emit(SliderError());
    }
  }
}
