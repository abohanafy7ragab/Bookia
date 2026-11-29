part of 'slider_cubit.dart';

@immutable
sealed class SliderState {}

final class SliderInitial extends SliderState {}
final class SliderLaoding extends SliderState {}

final class SliderError extends SliderState {}

final class SliderSuccess extends SliderState {
  final List<SliderItem>? images;
  SliderSuccess({required this.images});
}