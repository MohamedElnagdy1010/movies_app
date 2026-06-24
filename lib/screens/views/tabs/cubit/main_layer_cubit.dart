import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'main_layer_state.dart';

class MainLayerCubit extends Cubit<MainLayerState> {
  MainLayerCubit() : super(MainLayerInitial());
}
