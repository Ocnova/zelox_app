import 'package:bloc/bloc.dart';
import 'package:zelox_app/cubit/home_state.dart';
import 'package:zelox_app/service/api_service.dart';

class HomeCubit extends Cubit<HomeState> {
  final ApiService apiService;
  HomeCubit(this.apiService) : super(HomeInitial());
  Future<void> fetchClothes() async {
    try {
      emit(HomeScreensLoading() as HomeState);
      final post = await apiService.getClothes();
      emit(HomeStateSuccesfully(post) as HomeState);
    } catch (e) {
      emit(HomeStateError(e.toString()));
    }
  }
}
