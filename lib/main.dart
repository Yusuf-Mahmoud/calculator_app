import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:calculator_app/core/theme/app_colors.dart';
import 'package:calculator_app/features/calculator/data/datasources/history_local_data_source.dart';
import 'package:calculator_app/features/calculator/data/repositories/history_repository_impl.dart';
import 'package:calculator_app/features/calculator/domain/usecases/calculate_expression_usecase.dart';
import 'package:calculator_app/features/calculator/domain/usecases/history_usecases.dart';
import 'package:calculator_app/features/calculator/domain/usecases/process_input_usecase.dart';
import 'package:calculator_app/features/calculator/presentation/controllers/calculator_controller.dart';
import 'package:calculator_app/features/calculator/presentation/pages/calculator_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarBrightness: Brightness.dark,
    statusBarIconBrightness: Brightness.light,
  ));

  final historyRepository = HistoryRepositoryImpl(HistoryLocalDataSource());
  final controller = CalculatorController(
    processInputUseCase: ProcessCalculatorInputUseCase(
      CalculateExpressionUseCase(),
    ),
    calculateExpressionUseCase: CalculateExpressionUseCase(),
    saveHistoryUseCase: SaveCalculationHistoryUseCase(historyRepository),
    fetchHistoryUseCase: FetchCalculationHistoryUseCase(historyRepository),
    clearHistoryUseCase: ClearHistoryUseCase(historyRepository),
    deleteHistoryItemUseCase: DeleteHistoryItemUseCase(historyRepository),
  );

  runApp(CalculatorApp(controller: controller));
}

class CalculatorApp extends StatelessWidget {
  final CalculatorController controller;

  const CalculatorApp({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(primary: AppColors.gold),
      ),
      home: CalculatorPage(controller: controller),
    );
  }
}
