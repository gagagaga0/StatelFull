import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth App',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF3B6790)),
        useMaterial3: true,
      ),
      home: const AuthScreen(),
    );
  }
}

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLoginScreen = true;

  final TextEditingController _loginEmailController = TextEditingController();
  final TextEditingController _loginPasswordController = TextEditingController();
  final TextEditingController _registerNameController = TextEditingController();
  final TextEditingController _registerEmailController = TextEditingController();
  final TextEditingController _registerPasswordController = TextEditingController();
  final TextEditingController _registerAddressController = TextEditingController();

  bool rememberMe = false;
  bool isLoginObscure = true;
  bool isRegisterObscure = true;
  String gender = 'Laki-laki';
  String? selectedEducation;
  double experienceLevel = 0.0;
  bool enableNotification = true;
  bool agreeTerms = false;

  final List<String> educationList = ['SMA/SMK', 'D3', 'S1', 'S2', 'S3'];

  @override
  void dispose() {
    _loginEmailController.dispose();
    _loginPasswordController.dispose();
    _registerNameController.dispose();
    _registerEmailController.dispose();
    _registerPasswordController.dispose();
    _registerAddressController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleLogin() {
    final email = _loginEmailController.text.trim();
    final password = _loginPasswordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showMessage('Email dan password harus diisi.');
      return;
    }

    _showMessage('Login berhasil untuk $email');
  }

  void _handleRegister() {
    final name = _registerNameController.text.trim();
    final email = _registerEmailController.text.trim();
    final password = _registerPasswordController.text.trim();
    final address = _registerAddressController.text.trim();

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        selectedEducation == null ||
        address.isEmpty) {
      _showMessage('Lengkapi semua data sebelum mendaftar.');
      return;
    }

    if (!agreeTerms) {
      _showMessage('Harap setujui syarat dan ketentuan.');
      return;
    }

    _showMessage('Akun berhasil dibuat. Silakan login.');

    _loginEmailController.text = email;
    _loginPasswordController.text = password;

    setState(() {
      isLoginScreen = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              // Header Icon & Title
              CircleAvatar(
                radius: 40,
                backgroundColor: const Color(0xFFD3E5F8),
                child: Icon(
                  isLoginScreen ? Icons.lock : Icons.person_add,
                  size: 40,
                  color: const Color(0xFF2B78E4),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                isLoginScreen ? 'Selamat Datang' : 'Buat Akun Baru',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E1E1E),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                isLoginScreen
                    ? 'Silakan login untuk melanjutkan'
                    : 'Silakan lengkapi data untuk membuat akun',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 24),

              // Card Container
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F3F8),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: isLoginScreen ? _buildLoginForm() : _buildRegisterForm(),
              ),

              const SizedBox(height: 16),

              // Footer Toggle Button
              if (isLoginScreen)
                TextButton(
                  onPressed: () {
                    setState(() {
                      isLoginScreen = false;
                    });
                  },
                  child: const Text(
                    'Belum punya akun? Buat Akun Baru',
                    style: TextStyle(color: Color(0xFF2B78E4)),
                  ),
                )
              else
                TextButton(
                  onPressed: () {
                    setState(() {
                      isLoginScreen = true;
                    });
                  },
                  child: const Text(
                    'Sudah memiliki akun? Login',
                    style: TextStyle(
                      color: Color(0xFF2B78E4),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Form Login
  Widget _buildLoginForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInputLabel('Email'),
        const SizedBox(height: 6),
        TextField(
          controller: _loginEmailController,
          keyboardType: TextInputType.emailAddress,
          decoration: _buildInputDecoration(
            hintText: 'Masukkan email',
            prefixIcon: Icons.email_outlined,
          ),
        ),
        const SizedBox(height: 16),
        _buildInputLabel('Password'),
        const SizedBox(height: 6),
        TextField(
          controller: _loginPasswordController,
          obscureText: isLoginObscure,
          decoration: _buildInputDecoration(
            hintText: 'Masukkan password',
            prefixIcon: Icons.lock_outline,
            suffixIcon: IconButton(
              icon: Icon(
                isLoginObscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: Colors.grey[700],
              ),
              onPressed: () {
                setState(() {
                  isLoginObscure = !isLoginObscure;
                });
              },
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: rememberMe,
                    onChanged: (val) {
                      setState(() {
                        rememberMe = val ?? false;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8),
                const Text('Ingat saya', style: TextStyle(fontSize: 12)),
              ],
            ),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Lupa Password?',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF3B6790),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8EEF5),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            onPressed: _handleLogin,
            child: const Text(
              'LOGIN',
              style: TextStyle(
                color: Color(0xFF3B6790),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: const [
            Expanded(child: Divider()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'atau',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF3B6790)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            onPressed: () {
              setState(() {
                isLoginScreen = false;
              });
            },
            child: const Text(
              'BUAT AKUN BARU',
              style: TextStyle(
                color: Color(0xFF3B6790),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Widget Form Register
  Widget _buildRegisterForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInputLabel('Nama Lengkap'),
        const SizedBox(height: 6),
        TextField(
          controller: _registerNameController,
          decoration: _buildInputDecoration(
            hintText: 'Masukkan nama lengkap',
            prefixIcon: Icons.person_outline,
          ),
        ),
        const SizedBox(height: 16),
        _buildInputLabel('Email'),
        const SizedBox(height: 6),
        TextField(
          controller: _registerEmailController,
          keyboardType: TextInputType.emailAddress,
          decoration: _buildInputDecoration(
            hintText: 'contoh@email.com',
            prefixIcon: Icons.email_outlined,
          ),
        ),
        const SizedBox(height: 16),
        _buildInputLabel('Password'),
        const SizedBox(height: 6),
        TextField(
          controller: _registerPasswordController,
          obscureText: isRegisterObscure,
          decoration: _buildInputDecoration(
            hintText: 'Masukkan password',
            prefixIcon: Icons.lock_outline,
            suffixIcon: IconButton(
              icon: Icon(
                isRegisterObscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: Colors.grey[700],
              ),
              onPressed: () {
                setState(() {
                  isRegisterObscure = !isRegisterObscure;
                });
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildInputLabel('Jenis Kelamin'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['Laki-laki', 'Perempuan'].map((option) {
            final isSelected = gender == option;
            return ChoiceChip(
              label: Text(
                option,
                style: TextStyle(
                  fontSize: 12,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
              selected: isSelected,
              selectedColor: const Color(0xFF3B6790),
              backgroundColor: Colors.white,
              onSelected: (_) {
                setState(() {
                  gender = option;
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        _buildInputLabel('Pendidikan'),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: selectedEducation,
          decoration: _buildInputDecoration(
            hintText: 'Pilih pendidikan',
            prefixIcon: Icons.school_outlined,
          ),
          items: educationList.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(value, style: const TextStyle(fontSize: 14)),
            );
          }).toList(),
          onChanged: (val) {
            setState(() {
              selectedEducation = val;
            });
          },
        ),
        const SizedBox(height: 16),
        _buildInputLabel('Tingkat Pengalaman'),
        Slider(
          value: experienceLevel,
          min: 0,
          max: 100,
          onChanged: (val) {
            setState(() {
              experienceLevel = val;
            });
          },
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Pemula', style: TextStyle(fontSize: 11, color: Colors.grey)),
              Text('Ahli', style: TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildInputLabel('Alamat'),
        const SizedBox(height: 6),
        TextField(
          controller: _registerAddressController,
          maxLines: 3,
          decoration: _buildInputDecoration(
            hintText: 'Masukkan alamat lengkap',
            prefixIcon: Icons.home_outlined,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildInputLabel('Notifikasi'),
                Text(
                  'Aktifkan notifikasi aplikasi',
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
              ],
            ),
            Switch(
              value: enableNotification,
              onChanged: (val) {
                setState(() {
                  enableNotification = val;
                });
              },
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          color: Colors.grey[300],
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: const Text(
                  'Saya menyetujui syarat dan ketentuan',
                  style: TextStyle(fontSize: 12, color: Colors.black87),
                ),
              ),
              Checkbox(
                value: agreeTerms,
                onChanged: (val) {
                  setState(() {
                    agreeTerms = val ?? false;
                  });
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE8EEF5),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            onPressed: _handleRegister,
            icon: const Icon(Icons.grid_view, size: 18, color: Color(0xFF3B6790)),
            label: const Text(
              'REGISTRASI',
              style: TextStyle(
                color: Color(0xFF3B6790),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Helper Input Label
  Widget _buildInputLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Color(0xFF333333),
      ),
    );
  }

  // Helper Input Decoration
  InputDecoration _buildInputDecoration({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
      prefixIcon: Icon(prefixIcon, color: Colors.grey[700], size: 20),
      suffixIcon: suffixIcon,
      fillColor: Colors.white,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFF3B6790), width: 1.5),
      ),
    );
  }
}