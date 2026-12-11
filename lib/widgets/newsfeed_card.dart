import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class NewsFeedCard extends StatefulWidget {
  final String name;
  final String date;
  final String text;
  final String? imageAsset;
  final int likes;
  final int comments;
  final int shares;

  const NewsFeedCard({
    super.key,
    required this.name,
    required this.date,
    required this.text,
    this.imageAsset,
    this.likes = 0,
    this.comments = 0,
    this.shares = 0,
  });

  @override
  State<NewsFeedCard> createState() => _NewsFeedCardState();
}

class _NewsFeedCardState extends State<NewsFeedCard> {
  bool _liked = false;

  @override
  Widget build(BuildContext context) {
    final likeColor = _liked ? AppColors.facebookBlue : AppColors.greyText;

    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar + name + date
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.facebookBlue,
                  child: Text(
                    widget.name.isNotEmpty ? widget.name[0] : '?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.name,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: widget.date,
                      fontSize: 12.sp,
                      color: AppColors.greyText,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Post text
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: CustomText(text: widget.text, fontSize: 15.sp),
          ),
          SizedBox(height: 10.h),

          // Image only when the post has one (grey placeholder if file missing)
          if (widget.imageAsset != null)
            Image.asset(
              widget.imageAsset!,
              width: double.infinity,
              height: 200.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: double.infinity,
                height: 200.h,
                color: Colors.grey[300],
                child: const Icon(Icons.image, size: 48, color: Colors.grey),
              ),
            ),

          // Counts
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(
                  text: '${widget.likes + (_liked ? 1 : 0)} likes',
                  fontSize: 12.sp,
                  color: AppColors.greyText,
                ),
                CustomText(
                  text: '${widget.comments} comments  •  ${widget.shares} shares',
                  fontSize: 12.sp,
                  color: AppColors.greyText,
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Like / Comment / Share
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                onPressed: () => setState(() => _liked = !_liked),
                icon: Icon(
                  _liked ? Icons.thumb_up : Icons.thumb_up_alt_outlined,
                  color: likeColor,
                  size: 20.sp,
                ),
                label: CustomText(
                  text: 'Like',
                  fontSize: 13.sp,
                  color: likeColor,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.comment_outlined,
                    color: AppColors.greyText, size: 20.sp),
                label: CustomText(
                  text: 'Comment',
                  fontSize: 13.sp,
                  color: AppColors.greyText,
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: Icon(Icons.share_outlined,
                    color: AppColors.greyText, size: 20.sp),
                label: CustomText(
                  text: 'Share',
                  fontSize: 13.sp,
                  color: AppColors.greyText,
                ),
              ),
            ],
          ),

          // "Write a comment..."
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 4.h, 12.w, 12.h),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: CustomText(
                text: 'Write a comment...',
                fontSize: 13.sp,
                color: AppColors.greyText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}