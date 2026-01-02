import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/text_theme.dart';
import 'custom_interpretasi.dart';

class CustomSimpleBincangDetail extends StatelessWidget {
  final String title;
  final String data;
  final String? interpretasiValue;
  final bool isInterpretasi;
  final Color? interpretasiColor;

  const CustomSimpleBincangDetail({
    super.key,
    required this.title,
    required this.data,
    this.interpretasiValue,
    this.isInterpretasi = false,
    this.interpretasiColor,
  });

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10.w,
        children: [
          Expanded(
            child: Text(
              title,
              style: textTheme.font16Medium,
            ),
          ),
          if (isInterpretasi) ...[
            CustomInterpretasi(
              interpretasi: data,
              value: interpretasiValue,
              interpretasiColor: interpretasiColor ?? Colors.transparent,
            ),
          ] else ...[
            Text(
              data,
              textAlign: TextAlign.end,
              style: textTheme.font16Reguler,
            ),
          ],
        ],
      );
}
