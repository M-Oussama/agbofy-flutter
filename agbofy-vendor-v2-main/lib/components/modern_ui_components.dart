import 'package:flutter/material.dart';
import '../core/theme_constants.dart';
import '../models/theme/CustomTheme.dart';
import '../models/theme/ThemeItem.dart';

/// Collection de composants UI modernes avec dégradés et effets de relief pour l'application vendor
class ModernButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final ThemeItem theme;
  final double width;
  final double height;
  final bool isOutlined;
  final IconData? icon;

  const ModernButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.theme,
    this.width = double.infinity,
    this.height = 50,
    this.isOutlined = false,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: isOutlined
          ? BoxDecoration(
              borderRadius: BorderRadius.circular(BorderRadii.medium),
              border: Border.all(color: theme.surfaceColor, width: 2),
            )
          : BoxDecoration(
              gradient: theme.gradient,
              borderRadius: BorderRadius.circular(BorderRadii.medium),
              boxShadow: theme.shadows,
            ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(BorderRadii.medium),
          onTap: onPressed,
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    color: isOutlined ? theme.surfaceColor : theme.textColor,
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  text,
                  style: TextStyle(
                    color: isOutlined ? theme.surfaceColor : theme.textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ModernCard extends StatelessWidget {
  final Widget child;
  final ThemeItem theme;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;

  const ModernCard({
    Key? key,
    required this.child,
    required this.theme,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: theme.gradient,
        borderRadius: BorderRadius.circular(BorderRadii.large),
        boxShadow: theme.shadows,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(BorderRadii.large),
        child: InkWell(
          borderRadius: BorderRadius.circular(BorderRadii.large),
          onTap: onTap,
          child: Padding(
            padding: padding,
            child: child,
          ),
        ),
      ),
    );
  }
}

class ModernTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final String? Function(String?)? validator;

  const ModernTextField({
    Key? key,
    required this.hintText,
    required this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconPressed,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(BorderRadii.medium),
        boxShadow: ElevationShadows.light,
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          hintText: hintText,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(BorderRadii.medium),
            borderSide: BorderSide.none,
          ),
          prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
          suffixIcon: suffixIcon != null
              ? IconButton(
                  icon: Icon(suffixIcon),
                  onPressed: onSuffixIconPressed,
                )
              : null,
        ),
      ),
    );
  }
}

class ModernAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final ThemeItem theme;
  final bool centerTitle;
  final PreferredSizeWidget? bottom;

  const ModernAppBar({
    Key? key,
    required this.title,
    this.actions,
    required this.theme,
    this.centerTitle = true,
    this.bottom,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: theme.gradient,
        boxShadow: theme.shadows,
      ),
      child: AppBar(
        title: Text(title),
        centerTitle: centerTitle,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: actions,
        bottom: bottom,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(bottom != null ? kToolbarHeight + bottom!.preferredSize.height : kToolbarHeight);
}

class ModernDataTable extends StatelessWidget {
  final List<String> columns;
  final List<List<Widget>> rows;
  final ThemeItem theme;
  final Function(int)? onRowTap;

  const ModernDataTable({
    Key? key,
    required this.columns,
    required this.rows,
    required this.theme,
    this.onRowTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(BorderRadii.medium),
        boxShadow: ElevationShadows.light,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(BorderRadii.medium),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            headingRowColor: MaterialStateProperty.all(
              theme.surfaceColor.withOpacity(0.1),
            ),
            columns: columns
                .map((column) => DataColumn(
                      label: Text(
                        column,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ))
                .toList(),
            rows: List.generate(
              rows.length,
              (index) => DataRow(
                onSelectChanged: onRowTap != null ? (_) => onRowTap!(index) : null,
                color: MaterialStateProperty.resolveWith<Color?>(
                  (Set<MaterialState> states) {
                    if (states.contains(MaterialState.selected)) {
                      return theme.surfaceColor.withOpacity(0.1);
                    }
                    if (index % 2 == 0) {
                      return Colors.grey.withOpacity(0.05);
                    }
                    return null;
                  },
                ),
                cells: rows[index]
                    .map((cell) => DataCell(cell))
                    .toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ModernStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final ThemeItem theme;
  final VoidCallback? onTap;

  const ModernStatCard({
    Key? key,
    required this.title,
    required this.value,
    required this.icon,
    required this.theme,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ModernCard(
      theme: theme,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: theme.textColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.textColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(BorderRadii.small),
                ),
                child: Icon(
                  icon,
                  color: theme.textColor,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: TextStyle(
              color: theme.textColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class ModernChart extends StatelessWidget {
  final Widget chart;
  final String title;
  final ThemeItem theme;
  final List<Widget>? actions;

  const ModernChart({
    Key? key,
    required this.chart,
    required this.title,
    required this.theme,
    this.actions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ModernCard(
      theme: theme,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              if (actions != null)
                Row(
                  children: actions!,
                ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: chart,
          ),
        ],
      ),
    );
  }
}

class ModernFloatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final ThemeItem theme;
  final String? tooltip;

  const ModernFloatingActionButton({
    Key? key,
    required this.icon,
    required this.onPressed,
    required this.theme,
    this.tooltip,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: theme.gradient,
        shape: BoxShape.circle,
        boxShadow: theme.shadows,
      ),
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Icon(
              icon,
              color: theme.textColor,
            ),
          ),
        ),
      ),
    );
  }
}

class ModernProgressIndicator extends StatelessWidget {
  final double value;
  final ThemeItem theme;
  final double height;
  final double? width;
  final BorderRadius? borderRadius;

  const ModernProgressIndicator({
    Key? key,
    required this.value,
    required this.theme,
    this.height = 10.0,
    this.width,
    this.borderRadius,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: borderRadius ?? BorderRadius.circular(height / 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Stack(
        children: [
          Container(
            width: (width ?? double.infinity) * value,
            decoration: BoxDecoration(
              gradient: theme.gradient,
              borderRadius: borderRadius ?? BorderRadius.circular(height / 2),
              boxShadow: [
                BoxShadow(
                  color: theme.surfaceColor.withOpacity(0.3),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
