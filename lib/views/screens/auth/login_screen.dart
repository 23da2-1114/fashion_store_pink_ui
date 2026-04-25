import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/app_text_field.dart';
import '../home/main_shell.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});
  @override State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  void _submit() { if (_formKey.currentState?.validate() ?? false) { Navigator.pushReplacementNamed(context, MainShell.routeName); } }
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors:[Color(0xFFFCECF4),Color(0xFFF5D2E3)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
      child: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22,40,22,28),
        child: Form(key: _formKey, child: Column(children: [
          const SizedBox(height: 24),
          Text('Welcome Back', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 44),
          const Align(alignment: Alignment.centerLeft, child: Text('Email')),
          const SizedBox(height: 10),
          AppTextField(hintText:'Enter Email', prefixIcon:Icons.email_outlined, validator:(v)=> (v==null||!v.contains('@'))?'Enter a valid email':null),
          const SizedBox(height: 18),
          const Align(alignment: Alignment.centerLeft, child: Text('Password')),
          const SizedBox(height: 10),
          AppTextField(hintText:'Enter Password', prefixIcon:Icons.lock_outline, obscureText:true, validator:(v)=>(v==null||v.length<6)?'Minimum 6 characters':null),
          const SizedBox(height: 26),
          AppButton(label:'Login', onPressed:_submit, backgroundColor:AppColors.primaryDark, foregroundColor:Colors.white),
          const SizedBox(height:10),
          Align(alignment: Alignment.centerRight, child: TextButton(onPressed:(){}, child: const Text('Forgot Password?'))),
          const SizedBox(height:6),
          const Row(children:[Expanded(child:Divider()), Padding(padding: EdgeInsets.symmetric(horizontal:10), child: Text('OR')), Expanded(child:Divider())]),
          const SizedBox(height:18),
          const _SocialButton(label:'Continue with Google', color:Colors.white, foreground:Colors.black87, icon:Icons.g_mobiledata_rounded),
          const SizedBox(height:12),
          const _SocialButton(label:'Continue with Facebook', color:Color(0xFF3B5998), foreground:Colors.white, icon:Icons.facebook),
          const SizedBox(height:28),
          Row(mainAxisAlignment: MainAxisAlignment.center, children:[
            const Text("Don’t have an account? "),
            GestureDetector(onTap:()=>Navigator.pushNamed(context, RegisterScreen.routeName), child: const Text('Sign Up', style: TextStyle(color:AppColors.primaryDark, fontWeight:FontWeight.w700))),
          ]),
        ])),
      )),
    ),
  );
}
class _SocialButton extends StatelessWidget {
  final String label; final Color color; final Color foreground; final IconData icon;
  const _SocialButton({required this.label, required this.color, required this.foreground, required this.icon});
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, child: FilledButton.icon(
    style: FilledButton.styleFrom(backgroundColor: color, foregroundColor: foreground, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 14)),
    onPressed:(){}, icon: Icon(icon), label: Text(label)));
}
