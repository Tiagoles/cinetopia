import 'package:flutter_modular/flutter_modular.dart';
import 'package:treinamento_flutter/app/config/modules/core_module.dart';
import 'package:treinamento_flutter/app/config/modules/movie_module.dart';

import '../../ui/home/home.dart';

class HomeModule extends Module {
  @override
  List<Module> get imports => [CoreModule(), MovieModule()];

  @override
  void routes(RouteManager r) {
    r.child(
      Modular.initialRoute,
      child: (_) => HomePage(movieViewModel: Modular.get()),
    );
  }
}
