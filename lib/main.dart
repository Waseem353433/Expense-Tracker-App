import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_colors.dart';
import 'data/repositories/hive_settings_repository.dart';
import 'data/repositories/hive_transaction_repository.dart';
import 'domain/usecases/add_transaction_usecase.dart';
import 'domain/usecases/get_transactions_usecase.dart';
import 'domain/usecases/manage_settings_usecase.dart';
import 'domain/usecases/reset_app_data_usecase.dart';
import 'presentation/providers/spendwise_provider.dart';
import 'presentation/screens/main_shell_screen.dart';
import 'presentation/screens/onboarding_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Make the top status bar transparent so there is no black bar on top
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
    ),
  );

  // Initialize Hive local storage boxes before launching the app
  await Hive.initFlutter();
  await Hive.openBox(HiveSettingsRepository.boxName);
  await Hive.openBox(HiveTransactionRepository.boxName);

  final txRepo = HiveTransactionRepository();
  final settingsRepo = HiveSettingsRepository();

  runApp(
    ChangeNotifierProvider(
      create: (_) => SpendWiseProvider(
        getTransactionsUseCase: GetTransactionsUseCase(txRepo),
        addTransactionUseCase: AddTransactionUseCase(txRepo),
        manageSettingsUseCase: ManageSettingsUseCase(settingsRepo),
        resetAppDataUseCase: ResetAppDataUseCase(txRepo, settingsRepo),
      )..initializeApp(),
      child: const SpendWiseApp(),
    ),
  );
}

class SpendWiseApp extends StatelessWidget {
  const SpendWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpendWise',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        textTheme: GoogleFonts.outfitTextTheme(),
        useMaterial3: true,
      ),
      home: Consumer<SpendWiseProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return provider.settings.isOnboarded
              ? const MainShellScreen()
              : const OnboardingScreen();
        },
      ),
    );
  }
}
