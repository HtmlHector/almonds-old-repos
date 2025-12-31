import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AuthButton extends StatelessWidget {
  const AuthButton({
    super.key,
    required this.name,
    required this.color,
    this.onTap,
  });

  final String name;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(100),
      child: InkWell(
        borderRadius: BorderRadius.circular(100),
        onTap: onTap,
        splashColor: Colors.black12,
        // optional
        highlightColor: Colors.black12,
        // optional
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(width: 2),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              name == "Apple"
                  ? Icon(
                      Icons.apple,
                      size: 24,
                      color: Colors.white,
                    )
                  : Image.asset(
                      'assets/googleicon.png',
                      width: 24,
                      height: 24,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          Icons.g_mobiledata,
                          size: 24,
                          color: Colors.black,
                        );
                      },
                    ),
              const SizedBox(width: 12),
              Text(
                "Continue With $name",
                style: TextStyle(
                  color: name == "Apple" ? Colors.white : Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
