import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish_task/generated/assets/assets.gen.dart';
import 'package:stylish_task/generated/assets/colors.gen.dart';
import 'package:stylish_task/presentation/logic/home/home_notifier.dart';
import 'package:stylish_task/presentation/logic/home/home_state.dart';
import 'package:stylish_task/presentation/router/route_path.dart';
import 'package:stylish_task/presentation/widgets/common/custom_button.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(homeProvider.notifier).refreshUserData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final homeState = ref.watch(homeProvider);
    final homeNotifier = ref.read(homeProvider.notifier);

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: IconAssets.images.mainScreenBackgroundImage.image(
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 36),

                _buildUserInfoBlock(homeState),

                const Spacer(),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 21),
                  child: CustomButton(
                    text: 'Logout',
                    onPressed: () => _handleLogout(homeNotifier),
                    isLoading: homeState.hasLoading,
                    backgroundColor: ColorName.primary,
                    textColor: Colors.white,
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfoBlock(HomeState homeState) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (homeState.hasLoading)
          const Center(
            child: CircularProgressIndicator(color: ColorName.primary),
          )
        else if (homeState.hasError)
          const Center(
            child: Column(
              children: [
                Icon(Icons.error_outline, color: Colors.red, size: 32),
                SizedBox(height: 8),
                Text(
                  'Error loading user data',
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          )
        else if (homeState.userData != null)
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Test completed',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'You are signed in as: \n${homeState.userData!.email}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              if (homeState.userData!.additionalText != null &&
                  homeState.userData!.additionalText!.isNotEmpty)
                Column(
                  children: [
                    const SizedBox(height: 8),
                    const Text(
                      'Your text is:',
                      style: TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      homeState.userData!.additionalText!,
                      style: const TextStyle(
                        fontFamily: 'Montserrat',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
            ],
          )
        else
          const Center(
            child: Text(
              'No user data available',
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
          ),
      ],
    );
  }

  Future<void> _handleLogout(HomeNotifier homeNotifier) async {
    await homeNotifier.logout();

    if (mounted) {
      context.go(RoutePath.auth);
    }
  }
}
