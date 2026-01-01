import 'package:flutter/material.dart';
import 'package:rydr/shared/widgets/scaffold/app_scaffold.dart';

class ResidentsView extends StatelessWidget{
  const ResidentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Center(child: Text("Hello this is the Residents View")),
    );
  }
}