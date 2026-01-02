// invoice_screen.dart
import 'package:autorent/generated/assets.dart';
import 'package:autorent/l10n/app_localizations.dart';
import 'package:autorent/ui/screens/main/booking_detail/invoice/components/pay_invoice_button.dart';
import 'package:data/lib.dart';
import 'package:domain/lib.dart';
import 'package:flutter/material.dart';
import 'package:autorent/app/res/colors.dart';

class InvoiceScreen extends StatelessWidget {
  static const String route = "invoice";

  const InvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final invoiceJson = arguments?["invoice"] as Map<String, dynamic>?;
    final invoice =
        invoiceJson != null ? InvoiceModel.fromJson(invoiceJson) : null;

    final organization = invoice?.oc;
    final customer = invoice?.customer;
    final order = invoice?.order;
    final total = invoice?.total;
    final extensions = invoice?.orderExtensions ?? [];
    final additionalCharges = invoice?.additionalCharges ?? [];
    final extraCharges = invoice?.orderExtraCharges ?? [];

    if (invoice == null) {
      return  Scaffold(
        body: Center(
          child: Text('${AppLocalizations.of(context)?.noInvoiceData}'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: appSlate,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(color: appSlate),
              child: Row(
                children: [
                  InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => Navigator.of(context).pop(),
                    child: const Padding(
                      padding: EdgeInsets.all(6.0),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 22,
                        color: appBlack,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    "${AppLocalizations.of(context)?.invoice}",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: appBlack,
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 40), // Balance the header
                ],
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                physics: const ClampingScrollPhysics(),
                child: Column(
                  children: [
                    _buildHeaderSection(context, organization),
                    const SizedBox(height: 24),
                    _buildInvoiceInfoCard(context, invoice),
                    if (customer != null) ...[
                      const SizedBox(height: 24),
                      _buildCard(
                          context, _buildBillingInfoSection(context, customer)),
                    ],
                    if (order != null) ...[
                      const SizedBox(height: 24),
                      _buildCard(
                        context,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSectionHeader('${AppLocalizations.of(context)?.vehicleInformation}'),
                            const SizedBox(height: 12),
                            _buildInfoRow(
                                context, '${AppLocalizations.of(context)?.makeModel}:', order.title ?? '${AppLocalizations.of(context)?.n_a}'),
                            _buildInfoRow(context, '${AppLocalizations.of(context)?.duration}:',
                                order.description ?? '${AppLocalizations.of(context)?.n_a}'),
                            _buildInfoRow(context, '${AppLocalizations.of(context)?.baseAmount}:',
                                '${order.amount ?? '0'} ${organization?.currency}'),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    _buildCard(
                      context,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildSectionHeader('${AppLocalizations.of(context)?.chargesBreakdown}'),
                          const SizedBox(height: 12),
                          if (order != null)
                            _buildChargeRow(
                                context,
                                order.title ?? '${AppLocalizations.of(context)?.vehicleRental}',
                                order.amount ?? '0',
                                organization),
                          ...additionalCharges.map((charge) => _buildChargeRow(
                                context,
                                charge.title ?? '${AppLocalizations.of(context)?.additionalCharges}',
                                charge.amount ?? '0',
                                organization,
                              )),
                          ..._buildOrderExtensionRows(
                              context, extensions, organization),
                          ...extraCharges.map((extra) => _buildChargeRow(
                              context,
                              extra.title ?? '${AppLocalizations.of(context)?.extraCharge}',
                              extra.amount ?? '0',
                              organization)),
                        ],
                      ),
                    ),
                    if (total != null && organization != null) ...[
                      const SizedBox(height: 24),
                      _buildCard(
                        context,
                        Column(
                          children: [
                            _buildTotalRow(
                              context,
                              '${AppLocalizations.of(context)?.subTotal}:',
                              '${double.parse(total.subTotal ?? '0.00').toStringAsFixed(2)} ${organization.currency}',
                            ),
                            if (organization.taxStatus == "Y")
                              _buildTotalRow(
                                context,
                                '${AppLocalizations.of(context)?.government} ${organization.taxRate}${AppLocalizations.of(context)?.percentSymbol} ${organization.taxLabel}:',
                                '${((double.parse(total.government4 ?? '0.00'))).toStringAsFixed(2)} ${organization.currency}',
                              ),
                            const Divider(height: 16),
                            _buildTotalRow(
                              context,
                              '${AppLocalizations.of(context)?.totalAmount}:',
                              '${double.parse(total.totalAmount ?? '0.00').toStringAsFixed(2)} ${organization.currency}',
                            ),
                            _buildTotalRow(
                              context,
                              '${AppLocalizations.of(context)?.alreadyPaid}:',
                              '${double.parse(total.alreadyPaid ?? "0.00").toStringAsFixed(2)} ${organization.currency}',
                            ),
                            const Divider(height: 16, thickness: 2),
                            _buildTotalRow(
                              context,
                              '${AppLocalizations.of(context)?.totalDue}:',
                              '${double.parse(total.totalDue ?? '0.00').toStringAsFixed(2)} ${organization.currency}',
                              isBold: true,
                              textColor: appBlue,
                              fontSize: 18,
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 24),
                    PayInvoiceButton(
                        total: total,
                        organization: organization,
                        showPayButton: double.parse(total?.totalDue ?? "0") > 0 ? true : false,),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBillingInfoSection(BuildContext context, Customer customer) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('${AppLocalizations.of(context)?.userInformation}'),
        const SizedBox(height: 8),
        _buildInfoRow(context, '${AppLocalizations.of(context)?.name}:', customer.name ?? '${AppLocalizations.of(context)?.notProvided}'),
        _buildInfoRow(context, '${AppLocalizations.of(context)?.phone}:', customer.phone ?? '${AppLocalizations.of(context)?.notProvided}'),
        _buildInfoRow(context, '${AppLocalizations.of(context)?.email_cap}:', customer.email ?? '${AppLocalizations.of(context)?.notProvided}'),
        _buildInfoRow(context, '${AppLocalizations.of(context)?.address}:', customer.address ?? '${AppLocalizations.of(context)?.notProvided}'),
      ],
    );
  }

  List<Widget> _buildOrderExtensionRows(BuildContext context,
      List<InvoiceOrderExtensions> extensions, Organization? organization) {
    if (extensions.isEmpty) return [];

    return [
      Padding(
        padding: const EdgeInsets.only(bottom: 8.0),
        child: Text(
          '${AppLocalizations.of(context)?.orderExtensions}',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: appBlue,
              ),
        ),
      ),
      ...extensions.map((extension) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              extension.title ?? '${AppLocalizations.of(context)?.extension}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0, bottom: 8, top: 4),
              child: Text(
                extension.description ?? '${AppLocalizations.of(context)?.noDataSpecified}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: appGrayDark,
                    ),
              ),
            ),
          ],
        );
      }),
      _buildChargeRow(
          context,
          '${AppLocalizations.of(context)?.totalExtensions}:',
          '${extensions.fold(0.0, (sum, ext) => sum + double.parse(ext.amount ?? "0")).toStringAsFixed(2)} ',
          organization),
      const SizedBox(height: 8),
    ];
  }

  Widget _buildHeaderSection(BuildContext context, Organization? organization) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.15),
              spreadRadius: 2,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Image.asset(
              Assets.logoAppLogo,
              width: 185,
              height: 50,
            ),
            const SizedBox(height: 8),
            if (organization?.tradeName != null)
              Text(
                organization!.tradeName!,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            if (organization?.trn != null) ...[
              const SizedBox(height: 4),
              Text(
                '${AppLocalizations.of(context)?.call}: ${organization?.phoneNumber}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: appGrayDark,
                    ),
              ),
            ],
            const SizedBox(height: 4),
            Text(
              '${AppLocalizations.of(context)?.mail}: ${organization?.supportEmail}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: appGrayDark,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceInfoCard(BuildContext context, InvoiceModel invoice) {
    return _buildCard(
      context,
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${AppLocalizations.of(context)?.invoiceDate}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: appGrayDark,
                      fontSize: 12,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                _formatDate(DateTime.now()),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${AppLocalizations.of(context)?.invoiceNoHash}',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: appGrayDark,
                      fontSize: 12,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                invoice.oc?.trn ?? '${AppLocalizations.of(context)?.n_a}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: appBlue,
        fontWeight: FontWeight.bold,
        fontSize: 16,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildCard(BuildContext context, Widget child) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: appGrayDark,
                  ),
            ),
          ),
          Expanded(
            child: Text(
              value ?? '${AppLocalizations.of(context)?.n_a}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChargeRow(BuildContext context, String title, String amount,
      Organization? organization) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
          Text(
            '$amount ${organization?.currency}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalRow(
    BuildContext context,
    String label,
    String value, {
    bool isBold = false,
    Color? textColor,
    double fontSize = 16,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                  color: textColor,
                  fontSize: fontSize,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
                  color: textColor,
                  fontSize: fontSize,
                ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')} ${_getMonthName(date.month)} ${date.year}';
  }

  String _getMonthName(int month) {

    const monthsAr = [
      'يناير', // Jan
      'فبراير', // Feb
      'مارس', // Mar
      'أبريل', // Apr
      'مايو', // May
      'يونيو', // Jun
      'يوليو', // Jul
      'أغسطس', // Aug
      'سبتمبر', // Sep
      'أكتوبر', // Oct
      'نوفمبر', // Nov
      'ديسمبر'  // Dec
    ];

    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];

    if(PreferenceManager.getInstance().getCurrentLocale().languageCode == "ar"){
      return monthsAr[month - 1];
    }else {
      return months[month - 1];
    }
  }
}
