import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TheAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Key? appKey;
  final String? title;
  final Widget? titleWidget;
  final bool centerTitle;
  final bool isMultiSelectionMode;
  final int selectedCount;
  final List<Widget>? actions;
  final VoidCallback? onSelectAll;
  final VoidCallback? onDeselectAll;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final bool showBackArrow;
  final Color? arrowBackColor;

  final Widget? leadingWidget;
  final double? leadingWidth;
  final double? leadingHeight;

  // NEW: global content padding
  final EdgeInsets? contentPadding;

  final bool forceMaterialTransparency;
  final Color? backgroundColor;
  final double? toolbarHeight;
  final double? titleSpacing;
  final TextStyle? titleTextStyle;

  const TheAppBar({
    super.key,
    this.appKey,
    this.title,
    this.titleWidget,
    this.centerTitle = true,
    this.isMultiSelectionMode = false,
    this.selectedCount = 0,
    this.actions,
    this.onSelectAll,
    this.onDeselectAll,
    this.onDelete,
    this.onEdit,
    this.showBackArrow = true,
    this.arrowBackColor,
    this.leadingWidget,
    this.leadingWidth,
    this.leadingHeight,
    this.contentPadding,                   // NEW
    this.forceMaterialTransparency = true,
    this.backgroundColor,
    this.toolbarHeight,
    this.titleSpacing,
    this.titleTextStyle,
  });

  TextStyle get defaultTitleStyle => GoogleFonts.lexend(
    color: const Color(0xFF1F1F1F),
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 0.67,
    letterSpacing: 0.40,
  );

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight ?? 80);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      key: appKey,

      // APPLY CONTENT PADDING HERE
      title: Padding(
        padding: contentPadding ?? EdgeInsets.zero,
        child: isMultiSelectionMode
            ? Text(
          '$selectedCount Selected',
          style: titleTextStyle ?? defaultTitleStyle,
        )
            : (titleWidget ??
            Text(
              title ?? '',
              style: titleTextStyle ?? defaultTitleStyle,
            )),
      ),

      centerTitle: isMultiSelectionMode ? false : centerTitle,
      automaticallyImplyLeading: false,

      leading: Padding(
        padding: contentPadding ?? EdgeInsets.zero,
        child: showBackArrow
            ? IconButton(
          onPressed: () {
            if (isMultiSelectionMode) {
              onDeselectAll?.call();
            } else {
              Navigator.pop(context);
            }
          },
          icon: Icon(Icons.arrow_back, color: arrowBackColor ?? Colors.black),
        )
            : (leadingWidget != null
            ? SizedBox(
          width: leadingWidth,
          height: leadingHeight,
          child: Center(child: leadingWidget),
        )
            : null),
      ),

      actions: actions?.map((a) {
        return Padding(
          padding: contentPadding ?? EdgeInsets.zero,
          child: a,
        );
      }).toList(),

      forceMaterialTransparency: forceMaterialTransparency,
      backgroundColor: backgroundColor,
      toolbarHeight: toolbarHeight ?? 80,
      leadingWidth: leadingWidth,
      titleSpacing: titleSpacing,
    );
  }
}
