import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app/app_controller.dart';
import '../layout/app_metrics.dart';

/// 2. 登录 / 注册
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _nickname = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _code = TextEditingController();
  final TextEditingController _email = TextEditingController();

  bool _emailMode = false;
  bool _submitting = false;

  @override
  void dispose() {
    _nickname.dispose();
    _phone.dispose();
    _code.dispose();
    _email.dispose();
    super.dispose();
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _submit({bool asGuest = false}) async {
    if (_submitting) return;
    setState(() => _submitting = true);
    // 原型里是一次 ~300ms 的登录请求，这里保留同样的节奏。
    await Future<void>.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() => _submitting = false);
    AppScope.of(context).login(nickname: _nickname.text, asGuest: asGuest);
  }

  @override
  Widget build(BuildContext context) {
    final AppMetrics metrics = AppMetrics.of(context);
    final ThemeData theme = Theme.of(context);
    final ColorScheme scheme = theme.colorScheme;
    final TextTheme text = theme.textTheme;
    final double horizontal = metrics.isCompact ? 16 : 24;

    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: horizontal,
                vertical: 24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    '登录 / 注册',
                    style: text.headlineSmall?.copyWith(
                      fontSize: metrics.pageTitleSize,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '填写昵称与手机号，或先以游客身份体验',
                    style: text.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _FieldLabel('昵称'),
                  TextField(
                    controller: _nickname,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(hintText: '李同学'),
                  ),
                  const SizedBox(height: 12),
                  _FieldLabel('手机号'),
                  TextField(
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.next,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    decoration: const InputDecoration(hintText: '13800000000'),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      Expanded(
                        child: TextField(
                          controller: _code,
                          keyboardType: TextInputType.number,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: const InputDecoration(hintText: '验证码'),
                        ),
                      ),
                      const SizedBox(width: 4),
                      TextButton(
                        onPressed: () => _toast('验证码已发送（演示数据）'),
                        child: const Text('获取验证码'),
                      ),
                    ],
                  ),
                  if (_emailMode) ...<Widget>[
                    const SizedBox(height: 12),
                    _FieldLabel('邮箱'),
                    TextField(
                      controller: _email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(hintText: 'student@campus.edu'),
                    ),
                  ],
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () {
                        setState(() => _emailMode = !_emailMode);
                      },
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                      child: Text(_emailMode ? '切换手机号验证码' : '切换邮箱验证码'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton(
                    onPressed: _submitting ? null : _submit,
                    child: _submitting
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: scheme.onPrimary,
                            ),
                          )
                        : const Text('创建'),
                  ),
                  TextButton(
                    onPressed: _submitting ? null : () => _submit(asGuest: true),
                    child: const Text('游客登录'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        text,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}
