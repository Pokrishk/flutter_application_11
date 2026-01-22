import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Layouts',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: _purple),
      ),
      initialRoute: MedinowWelcome.route,
      routes: {
        MedinowWelcome.route: (_) => const MedinowWelcome(),
        DwdLogin.route: (_) => const DwdLogin(),
        DwdSignUp.route: (_) => const DwdSignUp(),
        DwdOnboarding.route: (_) => const DwdOnboarding(),
        HomePage.route: (_) => const HomePage(),
      },
    );
  }
}

class MedinowWelcome extends StatelessWidget {
  const MedinowWelcome({super.key});
  static const route = '/medinow';

  static const _bg = Color(0xFF0AA6A6);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Image.asset(
                  'assets/png/meditate.png',
                  width: MediaQuery.of(context).size.width,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 36),
                    const Text(
                      'medinow',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 52,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Meditate With Us!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 46),

                    _PillButton(
                      text: 'Sign in with Apple',
                      fill: Colors.white,
                      textColor: Colors.black,
                      onTap: () => Navigator.pushNamed(context, DwdLogin.route),
                    ),
                    const SizedBox(height: 14),
                    _PillButton(
                      text: 'Continue with Email or Phone',
                      fill: const Color(0xFFBFF5F5),
                      textColor: Colors.black,
                      onTap: () => Navigator.pushNamed(context, DwdLogin.route),
                    ),
                    const SizedBox(height: 18),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(context, DwdLogin.route),
                      child: const Text(
                        'Continue With Google',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 240),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.text,
    required this.fill,
    required this.textColor,
    required this.onTap,
  });

  final String text;
  final Color fill;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: fill,
      borderRadius: BorderRadius.circular(40),
      child: InkWell(
        borderRadius: BorderRadius.circular(40),
        onTap: onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 18),
          alignment: Alignment.center,
          child: Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class DwdLogin extends StatefulWidget {
  const DwdLogin({super.key});
  static const route = '/dwd-login';

  @override
  State<DwdLogin> createState() => _DwdLoginState();
}

class _DwdLoginState extends State<DwdLogin> {
  static const _purple = Color(0xFF4B1B6D);

  bool _hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),
              Center(
                child: SizedBox(
                  height: 140,
                  child: Image.asset(
                    'assets/png/logo_black.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 8),
              const Center(
                child: Text(
                  'Welcome Back',
                  style: TextStyle(
                    color: _purple,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              const Center(
                child: Text(
                  'Login to continue',
                  style: TextStyle(
                    color: _purple,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 26),

              const _FieldLabel('Email Address'),
              const SizedBox(height: 10),
              _OutlinedField(
                hint: 'designwithdesigners@gmail.com',
                prefix: SvgPicture.asset(
                  'assets/svg/Vector.svg',
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(_purple, BlendMode.srcIn),
                ),
              ),

              const SizedBox(height: 22),

              const _FieldLabel('Password'),
              const SizedBox(height: 10),
              _OutlinedField(
                hint: 'DesignWITHdesigners12345',
                obscure: _hidePassword,
                prefix: SvgPicture.asset(
                  'assets/svg/ri_lock-password-line.svg',
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(_purple, BlendMode.srcIn),
                ),
                suffix: IconButton(
                  onPressed: () => setState(() => _hidePassword = !_hidePassword),
                  icon: Icon(
                    _hidePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 8),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(10, 10),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: () {},
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: _purple,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _purple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, HomePage.route);
                  },
                  child: const Text(
                    'LOG IN',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.3,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don’t have an account? ",
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, DwdSignUp.route);
                    },
                    child: const Text(
                      'Sign up now',
                      style: TextStyle(
                        color: _purple,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 26),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  static const _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: _purple,
        ),
      ),
    );
  }
}

class _OutlinedField extends StatelessWidget {
  const _OutlinedField({
    required this.hint,
    required this.prefix,
    this.suffix,
    this.obscure = false,
  });

  static const _purple = Color(0xFF4B1B6D);

  final String hint;
  final Widget prefix;
  final Widget? suffix;
  final bool obscure;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        isDense: true,
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: prefix,
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 50, minHeight: 50),
        suffixIcon: suffix,
        hintText: hint,
        hintStyle: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.w600,
          fontSize: 12.5,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _purple, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _purple, width: 1.6),
        ),
      ),
    );
  }
}

class DwdSignUp extends StatefulWidget {
  const DwdSignUp({super.key});
  static const route = '/dwd-signup';

  @override
  State<DwdSignUp> createState() => _DwdSignUpState();
}

class _DwdSignUpState extends State<DwdSignUp> {
  static const _purple = Color(0xFF4B1B6D);

  bool _hidePassword = true;
  bool _hideConfirm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 30),
              Center(
                child: SizedBox(
                  height: 140,
                  child: Image.asset(
                    'assets/png/logo_black.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Center(
                child: Text(
                  'Create An Account',
                  style: TextStyle(
                    color: _purple,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),

              const SizedBox(height: 26),

              const _FieldLabel('Name'),
              const SizedBox(height: 10),
              _OutlinedField(
                hint: 'Design Withdesigners',
                prefix: const Icon(Icons.person_outline, color: _purple),
              ),

              const SizedBox(height: 22),

              const _FieldLabel('Email Address'),
              const SizedBox(height: 10),
              _OutlinedField(
                hint: 'designwithdesigners@gmail.com',
                prefix: SvgPicture.asset(
                  'assets/svg/Vector.svg',
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(_purple, BlendMode.srcIn),
                ),
              ),

              const SizedBox(height: 22),

              const _FieldLabel('Password'),
              const SizedBox(height: 10),
              _OutlinedField(
                hint: 'DesignWITHdesigners12345',
                obscure: _hidePassword,
                prefix: SvgPicture.asset(
                  'assets/svg/ri_lock-password-line.svg',
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(_purple, BlendMode.srcIn),
                ),
                suffix: IconButton(
                  onPressed: () => setState(() => _hidePassword = !_hidePassword),
                  icon: Icon(
                    _hidePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 22),

              const _FieldLabel('Confirm Password'),
              const SizedBox(height: 10),
              _OutlinedField(
                hint: 'DesignWITHdesigners12345',
                obscure: _hideConfirm,
                prefix: SvgPicture.asset(
                  'assets/svg/ri_lock-password-line.svg',
                  width: 22,
                  height: 22,
                  colorFilter: const ColorFilter.mode(_purple, BlendMode.srcIn),
                ),
                suffix: IconButton(
                  onPressed: () => setState(() => _hideConfirm = !_hideConfirm),
                  icon: Icon(
                    _hideConfirm
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: _purple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, HomePage.route);
                  },
                  child: const Text(
                    'SIGN UP',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.3,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Have an account already? ",
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text(
                      'Log in',
                      style: TextStyle(
                        color: _purple,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 26),
            ],
          ),
        ),
      ),
    );
  }
}

class DwdOnboarding extends StatefulWidget {
  const DwdOnboarding({super.key});
  static const route = '/dwd-onboarding';

  @override
  State<DwdOnboarding> createState() => _DwdOnboardingState();
}

class _DwdOnboardingState extends State<DwdOnboarding> {
  static const _purple = Color(0xFF4B1B6D);
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 14),
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 22),
                child: TextButton(
                  onPressed: () => Navigator.pushReplacementNamed(
                    context,
                    HomePage.route,
                  ),
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      color: _purple,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: SvgPicture.asset(
                'assets/svg/undraw_educator_re_s3jk.svg',
                height: 240,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                _Dot(active: true),
                _Dot(active: false),
                _Dot(active: false),
              ],
            ),
            const SizedBox(height: 36),
            const Text(
              'Welcome to DWD',
              style: TextStyle(
                color: _purple,
                fontSize: 28,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 46),
              child: Text(
                'Welcome as you learn a world\nchanging skill to get a better job.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  height: 1.25,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ),
            const Spacer(),
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 24, bottom: 16),
                child: SizedBox(
                  width: 150,
                  height: 54,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: _purple,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => Navigator.pushReplacementNamed(
                      context,
                      HomePage.route,
                    ),
                    child: const Text(
                      'Next',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 16,
                offset: Offset(0, -6),
                color: Color(0x14000000),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                active: index == 0,
                label: 'Home',
                icon: SvgPicture.asset(
                  'assets/svg/ant-design_home-filled.svg',
                  width: 28,
                  height: 28,
                  colorFilter: ColorFilter.mode(
                    index == 0 ? _purple : Colors.black54,
                    BlendMode.srcIn,
                  ),
                ),
                onTap: () => setState(() => index = 0),
              ),
              _NavItem(
                active: index == 1,
                label: 'My Courses',
                icon: SvgPicture.asset(
                  'assets/svg/ant-design_play-circle-outlined.svg',
                  width: 28,
                  height: 28,
                  colorFilter: ColorFilter.mode(
                    index == 1 ? _purple : Colors.black54,
                    BlendMode.srcIn,
                  ),
                ),
                onTap: () => setState(() => index = 1),
              ),
              _NavItem(
                active: index == 2,
                label: 'Blogs',
                icon: SvgPicture.asset(
                  'assets/svg/ant-design_read-outlined.svg',
                  width: 28,
                  height: 28,
                  colorFilter: ColorFilter.mode(
                    index == 2 ? _purple : Colors.black54,
                    BlendMode.srcIn,
                  ),
                ),
                onTap: () => setState(() => index = 2),
              ),
              _NavItem(
                active: index == 3,
                label: 'My Profile',
                icon: SvgPicture.asset(
                  'assets/svg/healthicons_ui-user-profile-outline.svg',
                  width: 28,
                  height: 28,
                  colorFilter: ColorFilter.mode(
                    index == 3 ? _purple : Colors.black54,
                    BlendMode.srcIn,
                  ),
                ),
                onTap: () => setState(() => index = 3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.active});
  final bool active;

  static const _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      margin: const EdgeInsets.symmetric(horizontal: 7),
      decoration: BoxDecoration(
        color: active ? _purple : const Color(0xFFD8D8D8),
        shape: BoxShape.circle,
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.active,
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final bool active;
  final String label;
  final Widget icon;
  final VoidCallback onTap;

  static const _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: active ? _purple : Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class HomePage extends StatelessWidget {
  const HomePage({super.key});
  static const route = '/home';

  static const Color _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 22),
          children: const [
            _HomeTopBar(),
            SizedBox(height: 14),
            _HomeGreeting(),
            SizedBox(height: 14),
            _HomeSearch(),
            SizedBox(height: 16),
            _HomeBanner(),
            SizedBox(height: 18),
            _HomeCourseHeader(),
            SizedBox(height: 10),
            _HomeTabs(),
            SizedBox(height: 14),
            _HomeCourseCard(
              title: 'Photoshop Course',
              rating: '5.0',
              duration: '5h 15m',
              iconAsset: 'assets/svg/group_21.svg'
            ),
            SizedBox(height: 14),
            _HomeCourseCard(
              title: '3D Design',
              rating: '4.6',
              duration: '10h 30m',
              iconAsset: 'assets/svg/group_22.svg',
            ),
            SizedBox(height: 14),
            _HomeCourseCard(
              title: '3D Design',
              rating: '4.6',
              duration: '10h 30m',
              iconAsset: 'assets/svg/group_22.svg',
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeTopBar extends StatelessWidget {
  const _HomeTopBar();

  static const Color _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    Widget sq() => Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: _purple,
            borderRadius: BorderRadius.circular(3),
          ),
        );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(children: [sq(), const SizedBox(width: 6), sq()]),
            const SizedBox(height: 6),
            Row(children: [sq(), const SizedBox(width: 6), sq()]),
          ],
        ),
        InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () => Navigator.pushNamed(context, DwdOnboarding.route),
          child: Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: Color(0xFFEFEFF2),
              shape: BoxShape.circle,
            ),
            child: ClipOval(
              child: SvgPicture.asset(
                'assets/svg/undraw_male_avatar_323b_1.svg',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}


class _HomeGreeting extends StatelessWidget {
  const _HomeGreeting();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Hello, Habibah',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w800,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 6),
        Text(
          'What do you want to learn?',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF8B8B8B),
          ),
        ),
      ],
    );
  }
}

class _HomeSearch extends StatelessWidget {
  const _HomeSearch();

  static const Color _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _purple, width: 1),
      ),
      child: Row(
        children: const [
          Icon(Icons.search, color: Color(0xFFB7B7B7), size: 20),
          SizedBox(width: 10),
          Text(
            'search..',
            style: TextStyle(
              color: Color(0xFFB7B7B7),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeBanner extends StatelessWidget {
  const _HomeBanner();

  static const _radius = 16.0;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(_radius), 
      child: Container(
        height: 122,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF3A0F59),
              Color(0xFF7B4A96),
            ],
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'New Course!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'User Experience Class',
                    style: TextStyle(
                      color: Color(0xFFE9DDF2),
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xFF6B3A86),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'View now',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: -6,
              bottom: -8,
              child: SvgPicture.asset(
                'assets/svg/group_8.svg',
                height: 130,
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              right: 6,
              bottom: 0,
              child: SvgPicture.asset(
                'assets/svg/working_remotely_1.svg',
                height: 110,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeCourseHeader extends StatelessWidget {
  const _HomeCourseHeader();

  static const Color _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Text(
          'Course',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Colors.black,
          ),
        ),
        Spacer(),
        Text(
          'View All',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: _purple,
          ),
        ),
      ],
    );
  }
}

class _HomeTabs extends StatelessWidget {
  const _HomeTabs();

  static const Color _purple = Color(0xFF4B1B6D);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _TabText('All', active: false),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: _purple,
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Text(
            'Design',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ),
        const SizedBox(width: 16),
        const _TabText('Programming', active: false),
        const SizedBox(width: 16),
        const _TabText('UI/UX', active: false),
      ],
    );
  }
}

class _TabText extends StatelessWidget {
  const _TabText(this.text, {required this.active});
  final String text;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: active ? const Color(0xFF4B1B6D) : const Color(0xFF8B8B8B),
        fontWeight: FontWeight.w700,
        fontSize: 13,
      ),
    );
  }
}

class _HomeCourseCard extends StatelessWidget {
  const _HomeCourseCard({
    required this.title,
    required this.rating,
    required this.duration,
    this.iconAsset = 'assets/svg/group_22.svg',
  });

  final String title;
  final String rating;
  final String duration;
  final String iconAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            blurRadius: 18,
            offset: Offset(0, 10),
            color: Color(0x12000000),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFF3F3F6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Center(
              child: SvgPicture.asset(
                iconAsset,
                width: 30,
                height: 30,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/svg/star.svg',
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        Color(0xFFF6C343),
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      rating,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF8B8B8B),
                      ),
                    ),
                    const SizedBox(width: 14),
                    SvgPicture.asset(
                      'assets/svg/clock.svg',
                      width: 16,
                      height: 16,
                      colorFilter: const ColorFilter.mode(
                        Colors.black,
                        BlendMode.srcIn,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      duration,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF8B8B8B),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

