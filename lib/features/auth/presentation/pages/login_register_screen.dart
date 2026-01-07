import 'package:amltha_ablak/core/injection/injection_container.dart';
import 'package:amltha_ablak/core/theme/color_palette.dart';
import 'package:amltha_ablak/features/auth/presentation/blocs/login_cubit/login_cubit.dart' show LoginCubit;
import 'package:amltha_ablak/features/auth/presentation/blocs/register_cubit/register_cubit.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/auth_tab_bar.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/login_form.dart';
import 'package:amltha_ablak/features/auth/presentation/widgets/auth_widgets/register_form.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_scalify/flutter_scalify.dart';


class AuthPage extends StatefulWidget {
  const AuthPage({super.key, required this.index});
final int index; 


  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  late PageController _pageController;
  late int _currentPage = widget.index;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.index);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    _pageController.animateToPage(
      
      index,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [
BlocProvider.value(value: getIt<LoginCubit>()),
BlocProvider.value(value: getIt<RegisterCubit>()),
      ],
      child: Scaffold(
        backgroundColor: ColorPalette.backgroundColor,
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/login.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Padding(
                  padding: 24.p,
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorPalette.cardAuthColor,
                      borderRadius: BorderRadius.circular(30..br),
                    ),
                    padding:  [25,35].p,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Tab Bar
                        AuthTabBar(
                          currentIndex: _currentPage,
                          onTabChanged: _onTabChanged,
                        ),
                         SizedBox(height: 32.h),
      
                        // PageView
                        SizedBox(
                          height: 550.h,
                          child: PageView(
                            reverse: true,
                            dragStartBehavior: DragStartBehavior.start,
                            controller: _pageController,
                            onPageChanged: (index) {
                              setState(() {
                                _currentPage = index;
                              });
                            },
                            children: const [
                              LoginForm(),
                              RegisterForm(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
