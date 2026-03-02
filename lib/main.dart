import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_task/api/api_service.dart';
import 'package:order_task/bloc/order_bloc.dart';
import 'package:order_task/pages/order_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OrderBloc(ApiService()),
      child: MaterialApp(home: CreateOrderScreen()),
    );
  }
}
