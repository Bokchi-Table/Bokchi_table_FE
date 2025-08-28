import 'package:flutter/material.dart';
import '../../services/user_service.dart';
import '../../utils/validators.dart';
import 'signup_success_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _phone = TextEditingController();
  bool _loading = false;
  String? _serverError;
  Map<String, dynamic>? _createdUser;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _serverError = null;
      _createdUser = null;
    });
    final svc = UserService();

    try {
      final result = await svc.signup(
        email: _email.text.trim(),
        password: _password.text,
        phone: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
      );

      if (result.success) {
        setState(() {
          _createdUser = result.data as Map<String, dynamic>?;
        });
        final email = (result.data?['email'] as String?) ?? _email.text.trim();

        // 폼 초기화
        _email.clear();
        _password.clear();
        _phone.clear();

        if (!mounted) return;
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => SignupSuccessScreen(email: email),
          ),
        );
      } else {
        setState(() => _serverError = result.error);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('회원가입 실패: ${result.error}')),
          );
        }
      }
    } catch (_) {
      setState(() => _serverError = '네트워크 오류: 서버와 통신할 수 없어요.');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('네트워크 오류: 서버에 연결할 수 없어요.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      } else {
        _loading = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final created = _createdUser;
    return Scaffold(
      appBar: AppBar(title: const Text('회원가입')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _email,
                    decoration: const InputDecoration(
                      labelText: '이메일',
                      hintText: 'name@example.com',
                    ),
                    validator: Validators.email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _password,
                    decoration: const InputDecoration(
                      labelText: '비밀번호 (8자 이상)',
                    ),
                    obscureText: true,
                    validator: Validators.password,
                    autofillHints: const [AutofillHints.newPassword],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _phone,
                    decoration: const InputDecoration(
                      labelText: '휴대폰 (선택)',
                      hintText: '01012345678',
                    ),
                    keyboardType: TextInputType.phone,
                    validator: Validators.phone,
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _loading ? null : _submit,
                      child: _loading
                          ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: SizedBox(
                          height: 20, width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                          : const Text('회원가입'),
                    ),
                  ),
                  if (_serverError != null) ...[
                    const SizedBox(height: 12),
                    Text('서버 오류: $_serverError',
                        style: const TextStyle(color: Colors.red)),
                  ],
                  if (created != null) ...[
                    const Divider(height: 32),
                    const Text('가입 결과',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    SelectableText(
                      created.toString(),
                      style: const TextStyle(fontFamily: 'monospace'),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}