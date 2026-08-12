import 'dart:ffi';


import 'package:flutter/material.dart';

class LoadingButton extends StatelessWidget{
  const LoadingButton({
    super.key,
    required this.label,
    required this.loading,
    required this.onPressed,
    required this.icon,



});


  final String label;
  final bool loading;
  final VoidCallback? onPressed;
  final IconData? icon;


  @override
  Widget build(BuildContext context) {

return SizedBox(
  width: double.infinity,
  child: ElevatedButton(
      onPressed: loading ? null : onPressed,
      child: loading ? const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2.4,
          color: Colors.white,
        ),
      )

          :Row(

        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if(icon != null)...[
            Icon(icon , size: 20), const SizedBox(width: 8),
          ],
        ],
      ),

  ),
);

  }



}