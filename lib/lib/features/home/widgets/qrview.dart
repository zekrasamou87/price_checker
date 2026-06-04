// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';

// import '../../../core/constant/color.dart';

// class MyQrView extends StatelessWidget {
//   MyQrView({super.key, required this.onQRViewCreated});
//   void Function(QRViewController) onQRViewCreated;

//   @override
//   Widget build(BuildContext context) {
//     final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

//     // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
//     var scanArea = (MediaQuery.of(context).size.width < 400 ||
//             MediaQuery.of(context).size.height < 400)
//         ? 150.0
//         : 300.0;
//     // To ensure the Scanner view is properly sizes after rotation
//     // we need to listen for Flutter SizeChanged notification and update controller
//     return QRView(
//       key: qrKey,
//       onQRViewCreated: onQRViewCreated,
//       // overlay: QrScannerOverlayShape(
//       //     borderColor: AppColor.primaryColor,
//       //     borderRadius: 10,
//       //     borderLength: 30,
//       //     borderWidth: 10,
//       //   cutOutSize: scanArea),
//       onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
//     );
//   }

//   void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
//     // log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
//     if (!p) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('no Permission')),
//       );
//     }
//   }
// }
//   // @override
//   // void dispose() {
//   //   controller?.dispose();
//   //   super.dispose();
//   // }