import 'package:autorent/app/res/colors.dart';
import 'package:autorent/ui/components/app_filled_button.dart';
import 'package:autorent/ui/components/app_input_field.dart';
import 'package:autorent/ui/dialogs/app_success_dialog.dart';
import 'package:autorent/ui/screens/main/bookings/my_bookings_view_model.dart';
import 'package:autorent/ui/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CollectionRequestSheet extends StatefulWidget {
  const CollectionRequestSheet({super.key});

  @override
  State<CollectionRequestSheet> createState() => _CollectionRequestSheetState();
}

class _CollectionRequestSheetState extends State<CollectionRequestSheet> {
  bool _isLoading = false;
  String remarks = "";

  late MyBookingsViewModel viewModel;

  @override
  void initState() {
    viewModel = context.read<MyBookingsViewModel>();
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 12,
        bottom: MediaQuery.of(context).viewInsets.bottom + 42,
      ),
      child: Container(
        decoration: BoxDecoration(
            color: appWhite, borderRadius: BorderRadius.circular(24)),
        child: Wrap(
          children: [
            Align(
              alignment: AlignmentDirectional.center,
              child: Container(
                width: 80,
                height: 4,
                decoration: BoxDecoration(
                    color: appGrayLight,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            12.height,
            Align(
              alignment: AlignmentDirectional.center,
              child: Text(
                "Request Collection",
                style: Theme.of(context)
                    .textTheme
                    .headlineMedium
                    ?.copyWith(fontWeight: FontWeight.w600, fontSize: 20),
              ),
            ),
            8.height,
            const Divider(
              thickness: 0.7,
              color: appGrayLight,
            ),
            Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  20.height,
                  Text(
                    "Your remarks",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  5.height,
                  AppInputField(
                    minLines: 3,
                    maxLines: 3,
                    hintText: "Please enter your remarks",
                    onUpdateInput: (value) {
                      remarks = value;
                    },
                  ),
                  12.height,
                  AppFilledButton(
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: appWhite,
                                strokeWidth: 2,
                              ))
                          : Text(
                              "Submit Request",
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(color: appWhite),
                            ),
                      onPressed: () {
                        if (remarks.isEmpty) {
                          context.showSnack(
                            message: "Please enter your remarks",
                          );
                          return;
                        }
                        setState(() {
                          _isLoading = true;
                        });
                        context
                            .read<MyBookingsViewModel>()
                            .requestForCollection(remarks)
                            .then((msg) {
                          setState(() {
                            _isLoading = false;
                            context.showSnack(message: msg);
                          });
                          if (context.mounted) {
                            Navigator.pop(context);
                            context.showAppDialog(
                                dialog: AppSuccessDialog(
                              title: "Collection Request",
                              message:
                                  "Your request for collection has been submitted successfully",
                              onButtonClick: () {
                               viewModel.fetchOrdersList();
                              },
                            ));
                          }
                        }, onError: (e) {
                          debugPrint(e);
                          setState(() {
                            _isLoading = false;
                            context.showSnack(message: e.toString());
                          });
                        });
                      }),
                  24.height,
                ]),
          ],
        ),
      ),
    );
  }
}
