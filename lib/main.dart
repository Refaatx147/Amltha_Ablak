import 'package:amltha_ablak/core/constants/supabase_constants.dart';
import 'package:amltha_ablak/core/injection/injection_container.dart';
import 'package:amltha_ablak/core/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

await Supabase.initialize(
    url: SupabaseConstants.supabaseUrl,
    anonKey: SupabaseConstants.supabaseAnonKey,
  );
    await InjectionContainer.initialize(); // مهم جداً

  runApp(const MainApp());
  
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return 
    
    
    
    MaterialApp.router(
      
       builder: (context, child) {
        return  ResponsiveProvider(
            child: child!,
          
          
        );
      },
      routerConfig: appRouter,
    )
    ;
  }
}
