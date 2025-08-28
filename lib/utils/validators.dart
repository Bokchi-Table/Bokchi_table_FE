import 'package:flutter/material.dart';

class Validators {
  static String? email(String? v) {
    final s = v?.trim() ?? '';
    if (s.isEmpty) return '이메일을 입력해 주세요.';
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(s);
    if (!ok) return '이메일 형식이 올바르지 않습니다.';
    return null;
  }

  static String? password(String? v) {
    final s = v ?? '';
    if (s.length < 8) return '비밀번호는 8자 이상이어야 합니다.';
    return null;
  }

  static String? phone(String? v) {
    final s = (v ?? '').trim();
    if (s.isEmpty) return null; // 선택 입력
    final ok = RegExp(r'^\d{9,11}$').hasMatch(s);
    if (!ok) return '숫자만 9~11자리로 입력해 주세요.';
    return null;
  }
}