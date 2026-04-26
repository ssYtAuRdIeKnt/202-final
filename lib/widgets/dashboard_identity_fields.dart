import 'package:flutter/material.dart';

import '../shared/widgets/pt_labeled_field.dart';

class DashboardIdentityFields extends StatelessWidget {
  const DashboardIdentityFields({
    super.key,
    required this.name,
    required this.email,
    required this.password,
  });

  final TextEditingController name;
  final TextEditingController email;
  final TextEditingController password;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PtLabeledField(
          label: 'Display name',
          field: TextFormField(
            controller: name,
            textInputAction: TextInputAction.next,
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Required' : null,
          ),
        ),
        const SizedBox(height: 12),
        PtLabeledField(
          label: 'Email',
          field: TextFormField(
            controller: email,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: (v) => (v == null || !v.contains('@')) ? 'Valid email' : null,
          ),
        ),
        const SizedBox(height: 12),
        PtLabeledField(
          label: 'Password (min 6)',
          field: TextFormField(
            controller: password,
            obscureText: true,
            textInputAction: TextInputAction.next,
            validator: (v) => (v == null || v.length < 6) ? 'Min 6 chars' : null,
          ),
        ),
      ],
    );
  }
}
