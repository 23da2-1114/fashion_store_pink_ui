import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/app_text_field.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName = '/register';
  const RegisterScreen({super.key});
  @override State<RegisterScreen> createState() => _RegisterScreenState();
}
class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  void _submit() { if (_formKey.currentState?.validate() ?? false) { Navigator.pushReplacementNamed(context, LoginScreen.routeName); } }
  @override
  Widget build(BuildContext context) => Scaffold(
    body: Container(
      decoration: const BoxDecoration(gradient: LinearGradient(colors:[Color(0xFFFBEAF3),Color(0xFFF4CFE2)], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
      child: SafeArea(child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22,24,22,28),
        child: Form(key: _formKey, child: Column(children: [
          const SizedBox(height: 18),
          Text('Create Account', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 32),
          const Align(alignment: Alignment.centerLeft, child: Text('Full Name')),
          const SizedBox(height: 10),
          AppTextField(hintText:'Enter Full Name', prefixIcon:Icons.person_outline, validator:(v)=>(v==null||v.trim().isEmpty)?'Enter your name':null),
          const SizedBox(height: 18),
          const Align(alignment: Alignment.centerLeft, child: Text('Email')),
          const SizedBox(height: 10),
          AppTextField(hintText:'Enter Email', prefixIcon:Icons.email_outlined, validator:(v)=>(v==null||!v.contains('@'))?'Enter a valid email':null),
          const SizedBox(height: 18),
          const Align(alignment: Alignment.centerLeft, child: Text('Password')),
          const SizedBox(height: 10),
          AppTextField(hintText:'Enter Password', prefixIcon:Icons.lock_outline, obscureText:true, validator:(v)=>(v==null||v.length<6)?'Minimum 6 characters':null),
          const SizedBox(height: 18),
          AppTextField(hintText:'Confirm Password', prefixIcon:Icons.lock_outline, obscureText:true, validator:(v)=>(v==null||v.length<6)?'Minimum 6 characters':null),
          const SizedBox(height: 34),
          AppButton(label:'Sign Up', onPressed:_submit, backgroundColor:AppColors.primaryDark, foregroundColor:Colors.white),
          const SizedBox(height: 28),
          Row(mainAxisAlignment: MainAxisAlignment.center, children:[
            const Text('Already have an account? '),
            GestureDetector(onTap:()=>Navigator.pushReplacementNamed(context, LoginScreen.routeName), child: const Text('Login', style: TextStyle(color:AppColors.primaryDark, fontWeight:FontWeight.w700))),
          ]),
        ])),
      )),
    ),
  );
}
