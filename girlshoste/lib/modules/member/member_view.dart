import 'package:flutter/material.dart';
import 'package:rydr/shared/widgets/scaffold/app_scaffold.dart';


class MemberView extends StatelessWidget{
  const MemberView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Text("This is the memberview page"),
    );
  }
}
