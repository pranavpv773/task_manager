import 'dart:convert';
import 'dart:developer';

import 'package:bottom_picker/bottom_picker.dart';
import 'package:bottom_picker/resources/arrays.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:task_manager/constants/extensions.dart';
import 'package:task_manager/constants/theme/view_model/theme_notifier.dart';

import 'colors.dart';

Widget text({
  String? text,
  double? size,
  Color? color,
  int? maxLines,
  TextAlign? textAlign,
  FontWeight? fontWeight,
  String? fontFamily,
  TextDecoration? decoration,
  TextOverflow? overFlow,
  double? wordSpacing,
  double? letterSpacing,
  TextDecorationStyle? decorationStyle,
  Color? decorationColor,
}) {
  return Text(
    text ?? '',
    maxLines: maxLines,
    textAlign: textAlign,
    style: TextStyle(
      fontSize: size,
      color: color,
      fontWeight: fontWeight,
      decoration: decoration,
      decorationColor: decorationColor,
      overflow: overFlow,
      fontFamily: fontFamily,
      wordSpacing: wordSpacing,
      letterSpacing: letterSpacing,
      decorationStyle: decorationStyle,
    ),
  );
}

InkWell button({
  double? height,
  double? width,
  EdgeInsetsGeometry? padding,
  Color? color,
  Color? borderColor,
  BorderRadius? borderRadius,
  String? name,
  Function()? onTap,
  double? fontSize,
  Color? textColor = AppColor.white,
  bool isLoading = false,
  FontWeight? fontWeight,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: padding,
      height: height,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColor.primary.withOpacity(.8),
            AppColor.primary.withOpacity(.8),
            AppColor.primary,
            AppColor.primary,
          ],
          // Optional: Define stops for custom color distribution
          // stops: [0.0, 0.5, 1.0],
        ),
        border: Border.all(color: borderColor ?? AppColor.transparent),
        color: color ?? AppColor.primary,
        borderRadius: borderRadius ?? BorderRadius.circular(3),
      ),
      child: Center(
        child: isLoading
            ? const CupertinoActivityIndicator(color: AppColor.black)
            : text(
                text: name ?? 'Continue',
                size: fontSize,
                color: textColor,
                fontWeight: fontWeight,
                fontFamily: GoogleFonts.urbanist().fontFamily,
              ),
      ),
    ),
  );
}

CachedNetworkImage image({required String url, double? height, double? width, double radius = 0}) {
  return CachedNetworkImage(
    imageUrl: url,
    height: height,
    width: width,
    imageBuilder: (context, imageProvider) {
      return Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
        ),
      );
    },
    placeholder: (context, url) => Center(
      child: SizedBox(
        height: height,
        width: width,
        child: const Center(child: CircularProgressIndicator(color: AppColor.darkBlue)),
      ),
    ),
    // errorWidget: (context, url, error) {
    //   return Image.asset(search, fit: BoxFit.cover);
    // },
  );
}

String encodeParams(Map<String, dynamic> params) {
  return base64Url.encode(utf8.encode(jsonEncode(params)));
}

Map<String, dynamic> decodeParams(String token) {
  return jsonDecode(utf8.decode(base64Url.decode(token)));
}

Widget buildCommonTextFormField({
  List<TextInputFormatter>? inputFormatters,
  bool expands = false,
  Color borderColor = Colors.black12,
  required Color bgColor,
  required String hintText,
  Color hintTextColor = AppColor.black60,
  Widget? prefixIcon,
  Color color = AppColor.black,
  required TextInputType keyboardType,
  required TextInputAction textInputAction,
  String? Function(String?)? validator,
  int? maxLength,
  required TextEditingController? controller,
  EdgeInsetsGeometry? contentPadding = const EdgeInsets.only(left: 30, top: 8, bottom: 8, right: 10),
  bool obscureText = false,
  Widget? suffixIcon,
  void Function()? onTap,
  bool enabled = true,
  bool readOnly = false,
  double radius = 8,
  int? minLine,
  int? maxLine,
  FocusNode? focusNode,
  bool isFromChat = false,
  void Function(String)? onChanged,
  required BuildContext context,
  bool isFromPhoneText = false,
}) {
  final themeNotifier = Provider.of<ThemeNotifier>(context);
  bool isDarkMode = themeNotifier.themeMode == ThemeMode.dark;
  return Consumer<ThemeNotifier>(
    builder: (context, notifier, child) {
      return TextFormField(
        onChanged: onChanged,
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        onTap: onTap,
        inputFormatters: inputFormatters,
        style: GoogleFonts.urbanist(color: isDarkMode ? AppColor.white : color, fontSize: 14),
        expands: expands,
        keyboardType: keyboardType,
        obscureText: obscureText,
        textInputAction: textInputAction,
        enabled: enabled,
        focusNode: focusNode,
        decoration: InputDecoration(
          prefixIcon: prefixIcon,
          counterText: '',
          contentPadding: contentPadding,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: isFromPhoneText
                ? BorderSide.none
                : BorderSide(color: isDarkMode ? AppColor.black40 : Color(0x26000000)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: isFromPhoneText
                ? BorderSide.none
                : BorderSide(color: isDarkMode ? AppColor.black40 : Color(0x26000000)),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: isFromPhoneText
                ? BorderSide.none
                : BorderSide(color: isDarkMode ? AppColor.black40 : Color(0x26000000)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(radius),
            borderSide: isFromPhoneText
                ? BorderSide.none
                : BorderSide(color: isDarkMode ? AppColor.black40 : Color(0x26000000)),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.never,
          suffixIcon: suffixIcon,
          fillColor: bgColor,
          filled: true,
          hint: text(
            text: hintText,
            color: isDarkMode ? AppColor.white.withOpacity(.4) : AppColor.black.withOpacity(.8),
            size: 12,
            fontWeight: FontWeight.w300,
            fontFamily: GoogleFonts.inter().fontFamily,
          ),
          // labelText: hintText,
        ),
        validator: validator,
        maxLength: maxLength,
        controller: controller,
        readOnly: readOnly,
        minLines: minLine,
        maxLines: maxLine,
      );
    },
  );
}

bool _isToastShowing = false;
void toast(BuildContext context, {String? title, int duration = 2, Color? backgroundColor}) {
  if (_isToastShowing) return;

  _isToastShowing = true;

  final scaffold = ScaffoldMessenger.of(context);
  final mediaQuery = MediaQuery.of(context);
  final bool isKeyboardOpen = mediaQuery.viewInsets.bottom > 0.0;

  scaffold
      .showSnackBar(
        SnackBar(
          backgroundColor: backgroundColor,
          duration: Duration(seconds: duration),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: Container(
            height: 30,
            width: double.infinity,
            alignment: Alignment.center,
            child: Text(
              title ?? 'Something went wrong',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(bottom: isKeyboardOpen ? mediaQuery.viewInsets.bottom : 15.0, left: 8.0, right: 8.0),
        ),
      )
      .closed
      .then((reason) {
        _isToastShowing = false;
      });
}

CircleAvatar circleAvatharWithIcon({
  required bool isImage,
  String? image,
  Color? iconColor,
  double? iconSize,
  double? radius1,
  double? radius2,
  required IconData icon,
}) {
  return CircleAvatar(
    radius: radius1 ?? 40.5,
    backgroundColor: const Color(0xffEAEAEA),
    child: Padding(
      padding: const EdgeInsets.all(0.5),
      child: CircleAvatar(
        radius: radius2 ?? 40,
        backgroundColor: AppColor.white,
        // backgroundImage: AssetImage('images/batman.jpg'),
        child: isImage == false
            ? Icon(icon, color: iconColor ?? const Color(0xff111719), size: 18)
            : Image.asset(image ?? "", width: 18, height: 18),
      ),
    ),
  );
}

InkWell buttonForScaffoldAppBar({
  double? height,
  double? width,
  Color? color,
  BorderRadius? borderRadius,
  String? name,
  Function()? onTap,
  double? fontSize,
  Color? textColor = AppColor.white,
  bool isLoading = false,
  EdgeInsetsGeometry? padding,
  FontWeight? fontWeight,
}) {
  return InkWell(
    onTap: onTap,
    child: Container(
      padding: padding,
      // height: height,
      // width: width ?? double.infinity,
      decoration: BoxDecoration(
        color: color ?? AppColor.darkBlue,
        borderRadius: borderRadius ?? BorderRadius.circular(4),
      ),
      child: Center(
        child: isLoading
            ? const CupertinoActivityIndicator(color: AppColor.white)
            : text(text: name ?? 'Continue', size: fontSize, color: textColor, fontWeight: fontWeight),
      ),
    ),
  );
}

void openDatePicker({
  required BuildContext context,
  required String title,
  required dynamic Function(dynamic)? onSubmit,
}) {
  BottomPicker.date(
    dateOrder: DatePickerDateOrder.dmy,
    buttonWidth: Responsive.width * 80,
    initialDateTime: DateTime.now(),
    maxDateTime: DateTime.now(),
    buttonSingleColor: AppColor.darkBlue,
    minDateTime: DateTime(2025),
    buttonPadding: 16,
    buttonStyle: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(100)),
    pickerTextStyle: TextStyle(
      color: AppColor.black,
      fontSize: 14,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w400,
    ),
    onChange: (index) {
      log(index.toString());
    },
    onSubmit: onSubmit,
    bottomPickerTheme: BottomPickerTheme.temptingAzure,
  ).show(context);
}

void openTimePicker({
  required BuildContext context,
  required String title,
  required dynamic Function(dynamic)? onSubmit,
}) {
  BottomPicker.time(
    initialTime: Time.now(),
    pickerTitle: const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: []),
    buttonWidth: Responsive.width * 80,
    buttonPadding: 16,
    buttonStyle: BoxDecoration(color: AppColor.darkBlue, borderRadius: BorderRadius.circular(100)),
    pickerTextStyle: TextStyle(
      color: AppColor.black,
      fontSize: 14,
      fontFamily: GoogleFonts.urbanist().fontFamily,
      fontWeight: FontWeight.w400,
    ),
    onSubmit: onSubmit,
  ).show(context);
}
