import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:order_task/api/api_service.dart';
import 'package:order_task/models/order.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc(this.apiService) : super(OrderInitial()) {
    on<SubmitOrderEvent>(submitOrder);
  }
  final ApiService apiService;

  Future<void> submitOrder(SubmitOrderEvent event, Emitter<OrderState> emit) async {
    emit(OrderLoading());

    try {
      final order = await apiService.createOrder(userId: event.userId, serviceId: event.serviceId);
      emit(OrderSuccess(order));
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }
}
