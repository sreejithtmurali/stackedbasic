 import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:stackedbasic/ui/Splash/splashviewmodel.dart';

import '../../constants/assets.gen.dart';



class Splashview extends StatelessWidget {
  const Splashview({super.key});

  @override
  Widget build(BuildContext context) {

    return ViewModelBuilder<SplashviewModel>.reactive(
      viewModelBuilder: () => SplashviewModel(),
      onViewModelReady: (viewModel) => viewModel.init(),

      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: Color(0xffd6afed),
          body: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0,end: 1.0),
              duration: Duration(seconds: 3),
              builder: (context, value, child) =>
                  Transform.scale(
                scale: value,
                    child: child,
              ),
            child: Center(
              child: Assets.images.logo.image(
                  height: 150,
                  width: 150,
                  fit: .cover
              ),
            ),
          )

        );
      },
    );
  }
}