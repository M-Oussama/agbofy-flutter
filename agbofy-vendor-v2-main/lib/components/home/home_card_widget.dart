import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constants.dart';
import '../../theme/app_theme.dart';

class HomeCardWidget extends StatefulWidget {
  const HomeCardWidget({
    Key? key,
    required this.index,
    required this.data,
    required this.selectedIndex,
    required this.press,
  }) : super(key: key);

  final int index;
  final List<Item> data;
  final int selectedIndex;
  final VoidCallback press;

  @override
  State<HomeCardWidget> createState() => _HomeCardWidgetState();
}

class _HomeCardWidgetState extends State<HomeCardWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.press,
      child: Container(
        constraints: BoxConstraints(minHeight: 100, minWidth: 30.w),
        padding: EdgeInsets.all(10*2),
        decoration: BoxDecoration(
          gradient: widget.selectedIndex == widget.index
              ? AppTheme.primaryGradient
              : null,
          color: widget.selectedIndex == widget.index
              ? null
              : Colors.white,
          borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
          boxShadow: widget.selectedIndex == widget.index
              ? AppTheme.primaryShadow
              : AppTheme.cardShadow,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 18.0,
              backgroundColor: widget.selectedIndex == widget.index
                  ? Colors.white
                  : AppTheme.primaryOrange,
              child: SvgPicture.asset(
                "assets/images/${widget.data[widget.index].icon}",
                color: widget.selectedIndex == widget.index
                    ? AppTheme.primaryOrange
                    : Colors.white,
                width: 14,
                height: 14,
              ),
            ),
            const SizedBox(width: 10.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    widget.data[widget.index].title,
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge!
                        .copyWith(fontSize: 20,fontWeight: FontWeight.bold,
                        color: widget.selectedIndex == widget.index
                  ? Colors.white
                  : blackColor,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    widget.data[widget.index].text1,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        fontWeight: FontWeight.bold,
                        color: widget.selectedIndex == widget.index
                  ? Colors.white
                  : blackColor,),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    widget.data[widget.index].text2,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith( 
                        color: widget.selectedIndex == widget.index
                  ? Colors.white
                  : Colors.black54,),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
