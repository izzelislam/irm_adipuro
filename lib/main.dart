import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/config/storage_config.dart';
import 'data/repositories/announcement_repository.dart';
import 'data/repositories/banner_repository.dart';
import 'data/repositories/prayer_repository.dart';
import 'data/repositories/taklim_repository.dart';
import 'data/repositories/user_repository.dart';
import 'data/services/supabase_storage_service.dart';
import 'features/auth/cubit/auth_cubit.dart';
import 'features/banner/cubit/info_cubit.dart';
import 'features/home/cubit/home_cubit.dart';
import 'features/prayer/cubit/prayer_cubit.dart';
import 'features/taklim/cubit/taklim_cubit.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize Supabase (optional - only needed if using Supabase)
  try {
    if (kDebugMode) print('🔄 Starting Supabase initialization...');
    
    await Supabase.initialize(
      url: 'https://oxahjskoyswmqacgirwg.supabase.co',
      anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im94YWhqc2tveXN3bXFhY2dpcndnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTkzMzg4NDgsImV4cCI6MjA3NDkxNDg0OH0.N4erDK6RXXFhg8LePocflJtHgR9EWJtsZKnxzqfiHnc',
    );

    if (kDebugMode) print('✅ Supabase client initialized successfully');

    // Initialize Supabase Storage service
    final supabaseClient = Supabase.instance.client;
    SupabaseStorageService().initialize(supabaseClient);

    if (kDebugMode) {
       print('✅ Supabase Storage Service initialized');
       print('📊 Supabase URL: https://oxahjskoyswmqacgirwg.supabase.co');
       print('🔑 Supabase Key: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...');
       print('🎯 Current Storage Provider: ${StorageConfig.currentProvider}');
     }
  } catch (e) {
    if (kDebugMode) {
      print('❌ Supabase initialization failed: $e');
      print('📝 This might be expected if Supabase is not properly configured');
    }
    // Continue without Supabase if initialization fails
  }

  await initializeDateFormatting('id_ID', null);
  runApp(const IRMApp());
}

class IRMApp extends StatefulWidget {
  const IRMApp({super.key});

  @override
  State<IRMApp> createState() => _IRMAppState();
}

class _IRMAppState extends State<IRMApp> {
  late final AppRouter _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouter();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (_) => TaklimRepository()),
        RepositoryProvider(create: (_) => PrayerRepository()),
        RepositoryProvider(create: (_) => BannerRepository()),
        RepositoryProvider(create: (_) => AnnouncementRepository()),
        RepositoryProvider(create: (_) => UserRepository()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                AuthCubit(userRepository: context.read<UserRepository>()),
          ),
          BlocProvider(
            create: (context) => HomeCubit(
              taklimRepository: context.read<TaklimRepository>(),
              prayerRepository: context.read<PrayerRepository>(),
              bannerRepository: context.read<BannerRepository>(),
              announcementRepository: context.read<AnnouncementRepository>(),
            ),
          ),
          BlocProvider(
            create: (context) =>
                TaklimCubit(repository: context.read<TaklimRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                PrayerCubit(repository: context.read<PrayerRepository>()),
          ),
          BlocProvider(
            create: (context) => InfoCubit(
              announcementRepository: context.read<AnnouncementRepository>(),
              bannerRepository: context.read<BannerRepository>(),
            ),
          ),
        ],
        child: MaterialApp.router(
          title: 'IRM Adipuro',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: const Locale('id', 'ID'),
          supportedLocales: const [Locale('en', 'US'), Locale('id', 'ID')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          routerConfig: _appRouter.router,
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
