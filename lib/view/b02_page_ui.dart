import 'package:material_ui/material_ui.dart';

import '../widgets/job_auth.dart';

class B02PageUI extends StatefulWidget {
  const B02PageUI({super.key});

  @override
  State<B02PageUI> createState() => _B02PageUIState();
}

class _B02PageUIState extends State<B02PageUI> {
  @override
  Widget build(BuildContext context) {
    return const JobAuth(register: false);
  }
}
