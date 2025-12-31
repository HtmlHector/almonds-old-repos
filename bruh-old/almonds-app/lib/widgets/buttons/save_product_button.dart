import 'package:flutter/material.dart';

class SaveProductButton extends StatefulWidget {
  const SaveProductButton({
    super.key,
    required this.onSave,
    this.initialSaved = false,
  });

  final Future<void> Function() onSave;
  final bool initialSaved;

  @override
  State<SaveProductButton> createState() => _SaveProductButtonState();
}

class _SaveProductButtonState extends State<SaveProductButton> {
  late bool _isSaved;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _isSaved = widget.initialSaved;
  }

  Future<void> _handleTap() async {
    if (_isSaved || _isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      await widget.onSave();
      setState(() {
        _isSaved = true;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      // Handle error if needed
    }
  }

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: _isSaved ? null : _handleTap,
      child: SizedBox(
        width: 120,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isLoading)
              SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).primaryColor,
                  ),
                ),
              )
            else if (_isSaved)
              Icon(
                Icons.check_circle,
                size: 18,
                color: Colors.green.shade600,
              ),
            if (_isLoading || _isSaved) SizedBox(width: 8),
            Flexible(
              child: Text(
                _isSaved ? "Saved" : "Save Product",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
