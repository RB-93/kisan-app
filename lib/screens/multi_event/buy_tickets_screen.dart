import 'package:dotted_border/dotted_border.dart';
import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gap/gap.dart';
// import 'package:go_router/go_router.dart';
import 'package:kisan_lite/constants.dart';
import 'package:kisan_lite/helpers/basic_helpers.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/helper/constants.dart';
import 'package:kisan_lite/helpers/multi_event/kisan_register/kisan_register.dart';
import 'package:kisan_lite/localisation/languages.dart';
import 'package:provider/provider.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:sn_progress_dialog/progress_dialog.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../firebase/master_control_model.dart';
import '../../helpers/navigation_helpers.dart';
import '../../helpers/pop_ups.dart';
import '../../providers/homescreen_provider.dart';
import '../../widgets/central_progress_indicator.dart';
import '../../widgets/white_text.dart';
import 'my_tickets_screen.dart';

class BuyTicketsScreen extends StatefulWidget {
  const BuyTicketsScreen({
    super.key,
    // this.isFromDeeplink = false,
  });

  // final bool isFromDeeplink;

  @override
  State<BuyTicketsScreen> createState() => _BuyTicketsScreenState();
}

class _BuyTicketsScreenState extends State<BuyTicketsScreen> {
  final _razorpay = Razorpay();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    if (!kIsWeb) {
      _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
      _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    }
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // if (widget.isFromDeeplink) {
        //   popAll(context);
        //   context.go('/home');
        //   return false;
        // }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            translate('buy_tickets'),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          leading: IconButton(
            onPressed: () {
              // if (widget.isFromDeeplink) {
              //   popAll(context);
              //   context.go('/home');
              // } else {
              pop(context);
              // }
            },
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
          ),
          actions: [
            Consumer<MasterControlModel>(
              builder: (
                context,
                masterControlModel,
                child,
              ) {
                return masterControlModel.showHowToBuyBtnOnBuyTicketPage == true
                    ? TextButton.icon(
                        onPressed: () async {
                          if (masterControlModel.howToBuyVideoLink != null &&
                              masterControlModel.howToBuyVideoLink!.isEmpty) {
                            return;
                          }
                          await launchUrlString(
                              'https://www.youtube.com/watch?v=${masterControlModel.howToBuyVideoLink}');
                        },
                        icon: const FaIcon(
                          FontAwesomeIcons.youtube,
                          size: 15,
                          color: grey,
                        ),
                        style: TextButton.styleFrom(
                          foregroundColor: strToColor(
                              KisanEvent.eventDetails.eventPrimaryColor!),
                        ),
                        label: Text(
                          translate("how_to_buy"),
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 11,
                            color: grey,
                          ),
                        ),
                      )
                    : const SizedBox.shrink();
              },
            ),
          ],
        ),
        body: !isLoading
            ? SingleChildScrollView(
                primary: true,
                child: Padding(
                  padding: const EdgeInsets.all(defaultPadding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        translate('select_quantity'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Gap(defaultPadding),
                      ListView.separated(
                        shrinkWrap: true,
                        primary: false,
                        itemBuilder: (context, index) {
                          final cartTickets = KisanEvent.cartTicketList[index];
                          return TicketTile(
                            name: cartTickets.ticket.appDisplayName,
                            ticketBackgroundColor:
                                cartTickets.ticket.secondaryColor,
                            ticketBorderColor: cartTickets.ticket.primaryColor,
                            haveDiscount: cartTickets.isDiscountAvailable,
                            ticketInstructions:
                                cartTickets.ticket.registerInstructions,
                            basePrice: cartTickets.ticket.basePrice,
                            displayPrice: cartTickets.ticket.displayPrice,
                            itemTotal: cartTickets.displayTotal,
                            quantity: cartTickets.noOfTickets,
                            ticketIconUrl: cartTickets.ticketIcon,
                            ticketMediaUrl: cartTickets.ticketMediaIcon,
                            onIncrease: () {
                              setState(() {
                                cartTickets.increase();
                              });
                            },
                            onDecrease: () {
                              setState(() {
                                cartTickets.decrease();
                              });
                            },
                            ticketNote: cartTickets.ticket.ticketNote,
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const Gap(defaultPadding);
                        },
                        itemCount: KisanEvent.cartTicketList.length,
                      ),
                      KisanEvent.haveTicketsInCart
                          ? KisanEvent.onlineDiscount > 0
                              ? _CalculationWidget(
                                  itemTotal: KisanEvent.originalPrice,
                                  // discount: KisanEvent.totalDiscount,
                                  onlineDiscount: KisanEvent.onlineDiscount,
                                  payable: KisanEvent.cartTicketTotal,
                                )
                              : const SizedBox.shrink()
                          : const SizedBox.shrink()
                    ],
                  ),
                ),
              )
            : const CentralProgressIndicator(),
        bottomNavigationBar: !isLoading
            ? _BottomWidget(
                onPayClicked: () {
                  if (KisanEvent.haveTicketsInCart) {
                    buyNow();
                  } else {
                    snak(context, translate('please_select_quantity'));
                  }
                },
                totalAmt: KisanEvent.cartTicketTotal.toInt(),
              )
            : const SizedBox.shrink(),
      ),
    );
  }

  void buyNow() async {
    ProgressDialog pd = ProgressDialog(context: context);

    pd.show(msg: 'Please wait...');

    final options = await KisanEvent.buyNow();

    _razorpay.open(options);

    pd.close();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    setState(() {
      isLoading = true;
    });
    final success = await KisanEvent.paymentSuccess(
      orderId: response.orderId,
      paymentId: response.paymentId,
      signature: response.signature,
    );
    setState(() {
      isLoading = false;
    });

    if (success) {
      if (!mounted) return;
      snak(context, translate('tickets_bought_successfully'));
      if (isEventDetailsJourney) {
        pop(context, true);
        push(context, const MyTicketsScreen());
      } else {
        pop(context, true);
        pop(context, true);

        push(context, const MyTicketsScreen());
      }

      context.read<HomeScreenProvider>().getAppStart();

      setState(() {
        isLoading = false;
      });
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    KisanEvent.paymentFailure(code: response.code, message: response.message);
    snak(context, response.message!);
  }
}

class _BottomWidget extends StatelessWidget {
  const _BottomWidget({
    required this.totalAmt,
    required this.onPayClicked,
  });

  final int totalAmt;
  final VoidCallback onPayClicked;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        KisanEvent.haveTicketsInCart
            ? KisanEvent.onlineDiscount > 0
                ? DottedBorder(
                  options: RectDottedBorderOptions(
                    color: red.withValues(alpha: 0.8),
                    dashPattern: const [7, 5],
                  ),
                    child: Container(
                      alignment: Alignment.center,
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: red.withValues(alpha: 0.8),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: defaultPadding / 5),
                      child: Text(
                        '${translate('you_are_saving')} ₹ ${KisanEvent.onlineDiscount.toInt()}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: white,
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink()
            : const SizedBox.shrink(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          height: 80,
          color: strToColor(KisanEvent.eventDetails.eventSecondaryColor!),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '₹ $totalAmt',
                    style: TextStyle(
                      color: strToColor(
                          KisanEvent.eventDetails.eventPrimaryColor!),
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    translate('total_amount'),
                    style: TextStyle(
                        color: strToColor(
                            KisanEvent.eventDetails.eventPrimaryColor!)),
                  ),
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: translate('i_accept'),
                        ),
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              if (KisanEvent
                                          .eventDetails.visitorRegisterTcLink ==
                                      null ||
                                  KisanEvent.eventDetails.visitorRegisterTcLink!
                                      .isEmpty) {
                                return;
                              }

                              launchUrlString(KisanEvent
                                  .eventDetails.visitorRegisterTcLink!);
                            },
                          text: translate('terms_conditions').toLowerCase(),
                          style: const TextStyle(
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                    style: const TextStyle(
                      fontSize: 9,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: onPayClicked,
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size.fromWidth(180),
                      backgroundColor: strToColor(
                          KisanEvent.eventDetails.eventPrimaryColor!),
                    ),
                    child: WText(translate('pay')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TicketTile extends StatelessWidget {
  const TicketTile({
    super.key,
    required this.name,
    required this.ticketBackgroundColor,
    required this.ticketBorderColor,
    this.haveDiscount = false,
    required this.ticketInstructions,
    required this.basePrice,
    required this.displayPrice,
    required this.itemTotal,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
    required this.ticketNote,
    required this.ticketIconUrl,
    required this.ticketMediaUrl,
  });

  final String? name;
  final bool haveDiscount;
  final double basePrice;
  final double displayPrice;
  final double itemTotal;
  final String? ticketNote;
  final String? ticketInstructions;
  final String? ticketIconUrl;
  final String? ticketMediaUrl;

  final String? ticketBackgroundColor;
  final String? ticketBorderColor;

  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  final int quantity;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: strToColor(ticketBackgroundColor!),
        borderRadius: BorderRadius.circular(defaultBorderRadius),
        border: Border.all(
          color: strToColor(ticketBorderColor!),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(defaultPadding / 2),
            child: Row(
              children: [
                ticketMediaUrl != null
                    ? Image.network(
                        ticketMediaUrl!,
                        alignment: Alignment.centerLeft,
                        width: 220,
                        height: 30,
                      )
                    : Row(
                        children: [
                          ticketIconUrl!.contains(".svg")
                              ? SvgPicture.network(
                                  ticketIconUrl!,
                                  height: 20,
                                  width: 20,
                                )
                              : Image.network(
                                  ticketIconUrl!,
                                  height: 20,
                                  width: 20,
                                ),
                          const Gap(defaultPadding / 2),
                          Text(
                            name ?? '',
                            style: TextStyle(
                              color: strToColor(ticketBorderColor!),
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹ ${basePrice.toInt()}',
                      style: const TextStyle(
                        color: grey,
                        fontSize: 18,
                      ),
                    ),
                    haveDiscount
                        ? Text(
                            '₹ ${displayPrice.toInt()}',
                            style: const TextStyle(
                              color: red,
                              fontSize: 14,
                              decoration: TextDecoration.lineThrough,
                              decorationColor: red,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ],
                ),
              ],
            ),
          ),
          ticketInstructions != null
              ? Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: defaultPadding / 2),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HtmlWidget(
                        ticketInstructions!,
                        onTapUrl: (url) {
                          return launchUrlString(url);
                        },
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: defaultPadding / 2,
              horizontal: defaultPadding / 2,
            ),
            child: DottedLine(
              dashColor: strToColor(ticketBorderColor!).withValues(alpha: 0.5),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(defaultPadding / 2),
            child: Row(
              children: [
                InkWell(
                  onTap: onDecrease,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(
                        color: black,
                        width: 1,
                      ),
                    ),
                    child: const Icon(Icons.remove),
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: defaultPadding),
                  child: Text(
                    quantity.toString(),
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                InkWell(
                  onTap: onIncrease,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      border: Border.all(
                        color: black,
                        width: 1,
                      ),
                    ),
                    child: const Icon(Icons.add),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding / 2,
              vertical: defaultPadding / 4,
            ),
            width: double.maxFinite,
            decoration: BoxDecoration(
              color: strToColor(ticketBorderColor!),
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(defaultBorderRadius - 1),
                bottomLeft: Radius.circular(defaultBorderRadius - 1),
              ),
            ),
            child: Text(
              ticketNote ?? '',
              style: const TextStyle(
                color: white,
                fontWeight: FontWeight.bold,
                fontSize: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalculationWidget extends StatelessWidget {
  const _CalculationWidget({
    required this.itemTotal,
    required this.onlineDiscount,
    required this.payable,
  });

  final double itemTotal;
  final double onlineDiscount;
  final double payable;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(
        top: defaultPadding,
        bottom: defaultPadding / 2,
      ),
      width: double.maxFinite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          separatorWidget(context),
          const Gap(defaultPadding / 2),
          Text(
            translate('payment_details'),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          const Gap(defaultPadding / 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                translate('item_total'),
                style: const TextStyle(fontSize: 16),
              ),
              Text(
                '₹ ${itemTotal.toInt()}',
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
          _divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    translate('online_discount'),
                    style: const TextStyle(fontSize: 16),
                  ),
                  Text(
                    translate('discount_applied_already'),
                    style: const TextStyle(
                      fontSize: 8,
                      color: red,
                    ),
                  ),
                ],
              ),
              Text(
                ' - ₹ ${onlineDiscount.toInt()}',
                style: TextStyle(
                  color: strToColor(KisanEvent.eventDetails.eventPrimaryColor!),
                ),
              ),
            ],
          ),
          _divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                translate('payable_amount'),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                '₹ ${payable.toInt()}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  SizedBox separatorWidget(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: defaultPadding,
      child: OverflowBox(
        maxWidth: MediaQuery.of(context).size.width,
        child: Divider(
          thickness: defaultPadding / 2,
          color: Colors.grey[300],
        ),
      ),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: defaultPadding / 2),
      child: DottedLine(
        dashColor: grey.withValues(alpha: 0.3),
      ),
    );
  }
}
