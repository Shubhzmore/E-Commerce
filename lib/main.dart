import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'bloc/product_bloc.dart';
import 'bloc/product_event.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox("favourites");
  runApp(
    BlocProvider(
      create: (context) => ProductBloc()..add(LoadProducts()),
      child: const MyApp(),
    ),
  );
}
