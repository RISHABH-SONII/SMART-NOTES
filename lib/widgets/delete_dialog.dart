import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DeleteDialog extends StatelessWidget {
  const DeleteDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.bg3,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(top: 16, bottom: 40, left: 20, right: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40, height: 4,
            decoration: BoxDecoration(color: AppTheme.border2, borderRadius: BorderRadius.circular(2)),
          ),
          SizedBox(height: 24),
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(
              color: AppTheme.coralDim,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.coral.withOpacity(0.3)),
            ),
            child: Icon(Icons.delete_outline_rounded, color: AppTheme.coral, size: 32),
          ),
          SizedBox(height: 16),
          Text(
            'Delete Note?',
            style: TextStyle(fontFamily: 'Syne', fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          SizedBox(height: 12),
          Text(
            'This action cannot be undone. The note and all its AI-generated content will be permanently removed.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.text3, fontSize: 13, height: 1.5),
          ),
          SizedBox(height: 24),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTheme.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('The Future of Neural Interfaces', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white)),
                      SizedBox(height: 4),
                      Text('Neuroscience · TechSpec · Oct 24, 2023', style: TextStyle(fontSize: 12, color: AppTheme.text3)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.border2),
                    ),
                    alignment: Alignment.center,
                    child: Text('Cancel', style: TextStyle(color: AppTheme.text2, fontSize: 14, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    // Actual delete logic
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFFFF6B6B), Color(0xFFEE3333)]),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: AppTheme.coral.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 6)),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: Text('Delete', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
