import 'package:material_ui/material_ui.dart';

import '../widgets/job_auth.dart';

class B03PageUI extends StatefulWidget {
  const B03PageUI({super.key});

  @override
  State<B03PageUI> createState() => _B03PageUIState();
}

class _B03PageUIState extends State<B03PageUI> {
  @override
  Widget build(BuildContext context) {
    return const JobAuth(register: true);
  }
}
