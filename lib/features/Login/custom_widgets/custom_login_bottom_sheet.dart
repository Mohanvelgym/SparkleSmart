import 'package:flutter/material.dart';
import 'package:sparkle_smart/utils/theme.dart' show AppTheme;

class CustomLoginBottomSheet extends StatelessWidget {
  final Widget logo;
  final List<Widget> fields;
  final Widget actionButton;
  final Widget? footer;
  final String? title;

  const CustomLoginBottomSheet({
    super.key,
    required this.logo,
    required this.fields,
    required this.actionButton,
    this.footer,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.of(context).viewInsets;
    // print('viewInsets ::::::: ${viewInsets.toString()}');

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          top: false,
          child: Align(
            alignment: Alignment.topCenter,
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(20)),
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/bg/bottom_bg.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: AnimatedPadding(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.only(bottom: viewInsets.bottom),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 15),
                    child: LayoutBuilder(
                      builder: (context, innerConstraints) {
                        return Column(
                          children: [
                            logo,
                            Text(
                              title ?? '',
                              style: AppTheme.headingStyle,
                            ),
                            Text(
                              '$title to get started',
                              style: AppTheme.bodycontentStyle,
                            ),
                            Expanded(
                              child: SingleChildScrollView(
                                physics: const ClampingScrollPhysics(),
                                child: ConstrainedBox(
                                  constraints: BoxConstraints(
                                      // minHeight: innerConstraints.maxHeight,
                                      ),
                                  child: IntrinsicHeight(
                                    child: Column(
                                      children: [
                                        const SizedBox(height: 20),
                                        ...fields.map((f) => Padding(
                                              padding: const EdgeInsets.only(
                                                  bottom: 12),
                                              child: f,
                                            )),
                                        const SizedBox(height: 25),
                                        actionButton,
                                        if (footer != null) ...[
                                          const SizedBox(height: 10),
                                          footer!,
                                          SizedBox(
                                            height: 20,
                                          )
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
