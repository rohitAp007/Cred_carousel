import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'data/datasources/carousel_remote_datasource.dart';
import 'data/repositories/carousel_repository_impl.dart';
import 'presentation/bloc/carousel_bloc.dart';
import 'presentation/screens/carousel_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    // Dependency injection
    final httpClient = http.Client();
    final remoteDataSource = CarouselRemoteDataSourceImpl(client: httpClient);
    final repository = CarouselRepositoryImpl(remoteDataSource: remoteDataSource);
    
    return MaterialApp(
      title: 'CRED Carousel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => CarouselBloc(repository: repository),
        child: const CarouselScreen(),
      ),
    );
  }
}
