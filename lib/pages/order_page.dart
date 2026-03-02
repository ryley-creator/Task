import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_task/bloc/order_bloc.dart';

class CreateOrderScreen extends StatelessWidget {
  const CreateOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Order')),
      body: Center(
        child: BlocBuilder<OrderBloc, OrderState>(
          builder: (context, state) {
            if (state is OrderLoading) {
              return const CircularProgressIndicator();
            }

            if (state is OrderError) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      context.read<OrderBloc>().add(SubmitOrderEvent(1, 101));
                    },
                    child: const Text('Retry'),
                  ),
                ],
              );
            }

            if (state is OrderSuccess) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 60),
                  const SizedBox(height: 12),
                  Text('Order ID: ${state.order.orderId}'),
                  Text('Status: ${state.order.status}'),
                ],
              );
            }

            return ElevatedButton(
              onPressed: () {
                context.read<OrderBloc>().add(SubmitOrderEvent(1, 101));
              },
              child: const Text('Create Order'),
            );
          },
        ),
      ),
    );
  }
}
