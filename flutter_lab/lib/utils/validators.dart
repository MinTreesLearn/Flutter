class Validators {
  static String? required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Không được để trống";
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.isEmpty) return "Không được để trống";

    final emailRegex = RegExp(
      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return "Email không hợp lệ";
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.isEmpty) return "Không được để trống";

    final phoneRegex = RegExp(r'^[0-9]{9,11}$');

    if (!phoneRegex.hasMatch(value)) {
      return "Số điện thoại không hợp lệ";
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return "Không được để trống";

    if (value.length < 6) {
      return "Mật khẩu phải >= 6 ký tự";
    }

    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return "Không được để trống";

    if (value != password) {
      return "Mật khẩu không khớp";
    }

    return null;
  }
}