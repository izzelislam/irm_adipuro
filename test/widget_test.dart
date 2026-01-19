import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:irm_adipuro/data/repositories/user_repository.dart';
import 'package:irm_adipuro/features/auth/cubit/auth_cubit.dart';
import 'package:irm_adipuro/features/auth/presentation/pages/login_page.dart';

void main() {
  testWidgets('Login page renders expected fields', (tester) async {
    final authCubit = AuthCubit(
      firebaseAuth: MockFirebaseAuth(),
      userRepository: UserRepository(firestore: FakeFirebaseFirestore()),
    );
    addTearDown(authCubit.close);

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<AuthCubit>.value(
          value: authCubit,
          child: const LoginPage(),
        ),
      ),
    );

    expect(find.text('Selamat datang kembali'), findsOneWidget);
    expect(find.text('Masuk'), findsWidgets);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });
}
