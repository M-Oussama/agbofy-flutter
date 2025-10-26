import 'dart:async';
import 'dart:io';

import 'package:agbofy_merchant_app/core/utils.dart';
// import 'package:file_picker/file_picker.dart'; // Temporairement désactivé
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/constants.dart';
import '../../core/models/Order.dart';
import 'AppButton.dart';
import 'AssignDeliveryMan.dart';
import 'ChangeStatusOrder.dart';
import 'PendingSaveShipment.dart';

class Modals {
  static Future<dynamic> showModalAssignDeliveryMan(
    BuildContext context, {
    required Order order,
  }) {
    return showCupertinoModalPopup(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AssignDeliveryMan(order: order);
      },
    );
  }

  static Future<dynamic> showModalUpdateStatusOrder(
    BuildContext context, {
    required Order order,
  }) {
    return showCupertinoModalPopup(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return ChangeStatusOrder(order: order);
      },
    );
  }

  static Future<dynamic> pendingLoading(BuildContext context,
      {String? message}) {
    return showCupertinoModalPopup(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return PendingSaveShipment(message: message);
      },
    );
  }


  static Future<Color?> openModalForColorPicker(
    BuildContext context, {
    String title = "Choisissez votre couleur",
    required Color pickerColor,
  }) {
    return showDialog<Color?>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (_, setState) {
            return AlertDialog(
              contentPadding: EdgeInsets.zero,
              titlePadding: EdgeInsets.zero,
              actionsPadding: EdgeInsets.zero,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              title: Container(
                padding: const EdgeInsets.all(10 * 2),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                ),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
              content: Container(
                padding: const EdgeInsets.all(10 * 2),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black12,
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
                child: SingleChildScrollView(
                  child: ColorPicker(
                    pickerColor: pickerColor,
                    hexInputBar: true,
                    onColorChanged: (Color color) {
                      setState(() => pickerColor = color);
                    },
                  ),
                ),
              ),
              actions: <Widget>[
                Container(
                  padding: const EdgeInsets.all(15),
                  child: SizedBox(
                    child: AppButton(
                      onPressed: () async {
                        Navigator.of(context).pop(pickerColor);
                      },
                      label: 'Valider',
                    ),
                  ),
                )
              ],
            );
          },
        );
      },
    );
  }

  static Future<XFile?> openModalForPicture(
    BuildContext context, {
    String title = "Importer une photo",
    String contentText = "Choisir la source de récupération de l'image ",
  }) {
    return showDialog<XFile?>(
      context: context,
      barrierDismissible: true,
      // barrierColor: color2[600],
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (_, setState) {
            return AlertDialog(
              contentPadding: EdgeInsets.zero,
              titlePadding: EdgeInsets.zero,
              actionsPadding: EdgeInsets.zero,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              title: Container(
                padding: const EdgeInsets.all(10 * 2),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
                ),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
              content: Container(
                padding: const EdgeInsets.all(10 * 2),
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: Colors.black12,
                      width: 1,
                      style: BorderStyle.solid,
                    ),
                  ),
                ),
                child: Text(
                  contentText,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              actions: <Widget>[
                Container(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: MediaQuery.of(context).size.width / 1.2,
                        child: AppButton(
                          onPressed: () async {
                            XFile? image = await getImage(context, 0);
                            Navigator.of(context).pop(image);
                          },
                          label: 'Galerie',
                        ),
                      ),
                    ],
                  ),
                )
              ],
            );
          },
        );
      },
    );
  }

  static Future<XFile?> getImage(BuildContext context, int option,
      {List<String> exts = imagesExtensions}) async {
    XFile? image;
    // Permission.camera.request();
    if (option == FROM_GALLERY) {
      // Utiliser ImagePicker au lieu de FilePicker temporairement
      image = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 70);
    } else {
      image = await ImagePicker().pickImage(source: ImageSource.camera, imageQuality: 30);
    }
    var isValidImage = await _verifyImage(context, image, option);
    if (!isValidImage) {
      return Future(() => null);
    }
    return image;
  }

  static Future<bool> _verifyImage(
    BuildContext context,
    XFile? image,
    int checkMode,
  ) async {
    if (image == null) {
      scaffoldMessenger(context, "Aucune image sélectionné");
      return false;
    }
    bool valid = File(image.path).isImage() || File(image.path).isDocument();

    if (!valid) {
      scaffoldMessenger(context, "Format non pris en charge");
      return false;
    }
    return true;
    // Navigator.of(context).pop(param);
  }

  static Future<DateTime?> showBottomModalSelectDate(
      BuildContext context, {
        DateTime? initialDateTime,
        DateTime? maximumDateSelected,
        DateTime? minimumDateSelected,
        CupertinoDatePickerMode? mode,
        required DateTime selectedDate,
        required Function(DateTime) onDateTimeChanged,
        double? height,
      }) {
    return showModalBottomSheet<DateTime>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(builder: (_, setState) {
          return Container(
            padding: const EdgeInsets.all(10 * 2),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: const Icon(Icons.clear),
                    )
                  ],
                ),
                Expanded(
                  child: CupertinoDatePicker(
                    onDateTimeChanged: (dateTimeChanged) {
                      /* if (dateTimeChanged
                          .isBefore(maximumDateSelected ?? DateTime.now())) {
                        // quand les dates postérieur au maximumDateSelected sont désactivé;
                        selectedDate = dateTimeChanged;
                      }*/
                      selectedDate = dateTimeChanged;
                      setState(() {});
                    },
                    initialDateTime: initialDateTime,
                    mode: mode ?? CupertinoDatePickerMode.date,
                    use24hFormat: true,
                    minimumDate: minimumDateSelected,
                    dateOrder: DatePickerDateOrder.dmy,
                    maximumDate: maximumDateSelected,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: AppButton(
                        onPressed: () {
                            Navigator.pop(context, selectedDate);
                          },
                          label: "Appliquer", ),
                    )
                  ],
                ),
              ],
            ),
          );
        });
      },
    );
  }
}
