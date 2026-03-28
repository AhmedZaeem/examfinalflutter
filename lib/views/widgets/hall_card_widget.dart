import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:examfinal/core/utils/assets_manager.dart';
import 'package:examfinal/core/utils/theme_manager.dart';
import 'package:examfinal/core/services/translation_service.dart';
import 'package:examfinal/core/utils/lang_constants.dart';
import 'package:examfinal/models/hall_model.dart';

class HallCardWidget extends StatelessWidget {
  final HallModel hall;
  final VoidCallback onBook;

  const HallCardWidget({super.key, required this.hall, required this.onBook});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color ?? Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.asset(
                  hall.imagePath,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildRatingBadge(),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildInfoSection(),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: _buildBookingButton(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: ThemeManager.primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            hall.rating.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: ThemeManager.primaryColor,
            ),
          ),
          const SizedBox(height: 2),
          SvgPicture.asset(
            AssetsManager.starIcon,
            width: 16,
            height: 16,
            colorFilter: const ColorFilter.mode(
              ThemeManager.secondaryColor,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hall.name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          hall.date,
          style: const TextStyle(
            fontSize: 12,
            color: ThemeManager.secondaryColor,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          hall.location,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }

  Widget _buildBookingButton() {
    final Color buttonColor = hall.isBooked
        ? ThemeManager.secondaryColor
        : const Color(0xFF2D2D2D);

    final String buttonText = hall.isBooked
        ? translate(LangConstants.booked)
        : translate(LangConstants.bookingNow);

    return ElevatedButton(
      onPressed: onBook,
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        elevation: 0,
      ),
      child: Text(
        buttonText,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

