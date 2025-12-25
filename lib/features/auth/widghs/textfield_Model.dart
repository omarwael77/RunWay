// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

class textfeild_Model extends StatefulWidget {
  final String hint;
  final bool obsac;
  final TextEditingController? controller;

  const textfeild_Model({
    super.key,
    required this.hint,
    required this.obsac,
    this.controller,
  });

  @override
  State<textfeild_Model> createState() => _textfeild_ModelState();
}

class _textfeild_ModelState extends State<textfeild_Model> {
  late bool _isObscure;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.obsac;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: widget.controller,
        obscureText: _isObscure,
        decoration: InputDecoration(
          hintText: widget.hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              width: 3,
              color: Colors.black),
          ),

          /// 👁️ أيقونة إظهار / إخفاء الباسورد
          suffixIcon: widget.obsac
              ? IconButton(
                  icon: Icon(
                    _isObscure
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _isObscure = !_isObscure;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
