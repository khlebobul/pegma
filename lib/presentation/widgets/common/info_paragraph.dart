import 'package:material_ui/material_ui.dart';
import 'package:pegma/core/constants/app_constants.dart';
import 'package:pegma/core/themes/app_theme.dart';

class InfoParagraph extends StatelessWidget {
  final String text;
  final EdgeInsets? padding;
  final TextStyle? textStyle;

  const InfoParagraph({
    super.key,
    required this.text,
    this.padding,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = UIThemes.of(context);

    return Padding(
      padding:
          padding ??
          const EdgeInsets.only(bottom: GeneralConsts.verticalPadding * 2),
      child: Text(
        text,
        style:
            textStyle ??
            theme.basicTextStyle.copyWith(color: theme.secondaryTextColor),
      ),
    );
  }
}
