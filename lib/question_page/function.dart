import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../nav_bar/nav_bar.dart';

Future<void> evaluateResult(
    int testID, int sum, String examName, String childId) async {
  String result;
  switch (testID) {
    case 101:
      result = evaluateing101(sum);
      break;
    case 102:
      result = evaluateing102(sum);
      break;
    case 103:
      result = evaluateing103(sum);
      break;
    case 104:
      result = evaluateing104(sum);
      break;
    case 105:
      result = evaluateing105(sum);
      break;
    case 106:
      result = evaluateing106(sum);
      break;
    case 201:
      result = evaluateing201(sum);
      break;
    case 202:
      result = evaluateing202(sum);
      break;
    case 203:
      result = evaluateing203(sum);
      break;
    case 204:
      result = evaluateing204(sum);
      break;
    case 205:
      result = evaluateing205(sum);
      break;
    case 206:
      result = evaluateing206(sum);
      break;
    case 207:
      result = evaluateing207(sum);
      break;
    case 208:
      result = evaluateing208(sum);
      break;
    case 209:
      result = evaluateing209(sum);
      break;
    case 301:
      result = evaluateing301(sum);
      break;
    case 302:
      result = evaluateing302(sum);
      break;
    case 303:
      result = evaluateing303(sum);
      break;
    case 304:
      result = evaluateing304(sum);
      break;
    case 305:
      result = evaluateing305(sum);
      break;
    case 306:
      result = evaluateing306(sum);
      break;
    case 307:
      result = evaluateing307(sum);
      break;
    case 308:
      result = evaluateing308(sum);
      break;
    case 309:
      result = evaluateing309(sum);
      break;
    case 310:
      result = evaluateing310(sum);
      break;
    case 401:
      result = evaluateing401(sum);
      break;
    case 402:
      result = evaluateing402(sum);
      break;
    case 403:
      result = evaluateing403(sum);
      break;
    case 404:
      result = evaluateing404(sum);
      break;
    case 405:
      result = evaluateing405(sum);
      break;
    case 406:
      result = evaluateing406(sum);
      break;
    case 407:
      result = evaluateing407(sum);
      break;
    case 408:
      result = evaluateing408(sum);
      break;
    case 409:
      result = evaluateing409(sum);
      break;
    case 410:
      result = evaluateing410(sum);
      break;
    case 501:
      result = evaluateing501(sum);
      break;
    case 502:
      result = evaluateing502(sum);
      break;
    case 503:
      result = evaluateing503(sum);
      break;
    case 504:
      result = evaluateing504(sum);
      break;
    case 505:
      result = evaluateing505(sum);
      break;
    case 506:
      result = evaluateing506(sum);
      break;
    case 507:
      result = evaluateing507(sum);
      break;
    case 508:
      result = evaluateing508(sum);
      break;
    case 509:
      result = evaluateing509(sum);
      break;
    case 510:
      result = evaluateing510(sum);
      break;
    default:
      result = 'Invalid testID';
  }
  final DocumentReference<Map<String, dynamic>> examDocument = FirebaseFirestore
      .instance
      .collection('users')
      .doc(FirebaseAuth.instance.currentUser!.uid)
      .collection('child')
      .doc(childId)
      .collection('exams')
      .doc('$testID');
  final Map<String, dynamic> data = {
    'Exam Name': examName,
    'Score': sum,
    'Evaluation': result
  };
  await examDocument.set(data);
  Get.offAll(() => const NavBar());
}

String evaluateing101(int result) {
  if (result >= 0 && result <= 58) {
    return "اداء ضعيف";
  } else if (result >= 59 && result <= 72) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing102(int result) {
  if (result >= 0 && result <= 16) {
    return "اداء ضعيف";
  } else if (result >= 17 && result <= 19) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing103(int result) {
  if (result >= 0 && result <= 7) {
    return "اداء ضعيف";
  } else if (result >= 8 && result <= 11) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing104(int result) {
  if (result == 0) {
    return "اداء ضعيف";
  } else if (result == 1) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing105(int result) {
  if (result >= 0 && result <= 8) {
    return "اداء ضعيف";
  } else if (result >= 9 && result <= 10) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing106(int result) {
  if (result >= 0 && result <= 10) {
    return "اداء ضعيف";
  } else if (result >= 11 && result <= 12) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing201(int result) {
  if (result >= 0 && result <= 59) {
    return "اداء ضعيف";
  } else if (result >= 60 && result <= 71) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing202(int result) {
  if (result >= 0 && result <= 20) {
    return "اداء ضعيف";
  } else if (result >= 21 && result <= 22) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing203(int result) {
  if (result >= 0 && result <= 11) {
    return "اداء ضعيف";
  } else if (result >= 12 && result <= 17) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing204(int result) {
  if (result == 0) {
    return "اداء ضعيف";
  } else if (result >= 1 && result <= 2) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing205(int result) {
  if (result >= 0 && result <= 9) {
    return "اداء ضعيف";
  } else if (result >= 10 && result <= 12) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing206(int result) {
  if (result >= 0 && result <= 12) {
    return "اداء ضعيف";
  } else if (result >= 13 && result <= 15) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing207(int result) {
  if (result == 0) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing208(int result) {
  if (result == 0) {
    return "لا تحسب";
  } else if (result >= 1 && result <= 3) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing209(int result) {
  if (result == 0) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing301(int result) {
  if (result >= 0 && result <= 69) {
    return "اداء ضعيف";
  } else if (result >= 70 && result <= 82) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing302(int result) {
  if (result >= 0 && result <= 21) {
    return "اداء ضعيف";
  } else if (result == 22) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing303(int result) {
  if (result >= 0 && result <= 16) {
    return "اداء ضعيف";
  } else if (result >= 17 && result <= 22) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing304(int result) {
  if (result >= 0 && result <= 2) {
    return "اداء ضعيف";
  } else if (result >= 3 && result <= 4) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing305(int result) {
  if (result >= 0 && result <= 11) {
    return "اداء ضعيف";
  } else if (result >= 12 && result <= 14) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing306(int result) {
  if (result >= 0 && result <= 13) {
    return "اداء ضعيف";
  } else if (result >= 14 && result <= 17) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing307(int result) {
  if (result >= 0 && result <= 1) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing308(int result) {
  if (result >= 0 && result <= 2) {
    return "اداء ضعيف";
  } else if (result >= 3 && result <= 5) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing309(int result) {
  if (result == 0) {
    return "اداء متوسط";
  } else if (result >= 1 && result <= 2) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing310(int result) {
  if (result >= 0 && result <= 8) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing401(int result) {
  if (result >= 0 && result <= 75) {
    return "اداء ضعيف";
  } else if (result >= 76 && result <= 87) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing402(int result) {
  if (result >= 0 && result <= 21) {
    return "اداء ضعيف";
  } else if (result == 22) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing403(int result) {
  if (result >= 0 && result <= 18) {
    return "اداء ضعيف";
  } else if (result >= 19 && result <= 25) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing404(int result) {
  if (result >= 0 && result <= 3) {
    return "اداء ضعيف";
  } else if (result >= 4 && result <= 6) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing405(int result) {
  if (result >= 0 && result <= 11) {
    return "اداء ضعيف";
  } else if (result >= 12 && result <= 14) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing406(int result) {
  if (result >= 0 && result <= 14) {
    return "اداء ضعيف";
  } else if (result >= 15 && result <= 17) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing407(int result) {
  if (result == 0) {
    return "اداء ضعيف";
  } else if (result >= 1 && result <= 4) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing408(int result) {
  if (result >= 0 && result <= 3) {
    return "اداء ضعيف";
  } else if (result >= 4 && result <= 6) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing409(int result) {
  if (result >= 0 && result <= 1) {
    return "اداء متوسط";
  } else if (result >= 2 && result <= 3) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing410(int result) {
  if (result >= 0 && result <= 4) {
    return "اداء ضعيف";
  } else if (result >= 5 && result <= 7) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing501(int result) {
  if (result >= 0 && result <= 82) {
    return "اداء ضعيف";
  } else if (result >= 83 && result <= 92) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing502(int result) {
  if (result >= 0 && result <= 21) {
    return "اداء ضعيف";
  } else if (result == 22) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing503(int result) {
  if (result >= 0 && result <= 20) {
    return "اداء ضعيف";
  } else if (result >= 21 && result <= 27) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing504(int result) {
  if (result >= 0 && result <= 5) {
    return "اداء ضعيف";
  } else if (result >= 6 && result <= 8) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing505(int result) {
  if (result >= 0 && result <= 12) {
    return "اداء ضعيف";
  } else if (result >= 13 && result <= 16) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing506(int result) {
  if (result >= 0 && result <= 15) {
    return "اداء ضعيف";
  } else if (result >= 16 && result <= 18) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing507(int result) {
  if (result >= 0 && result <= 3) {
    return "اداء ضعيف";
  } else if (result >= 4 && result <= 7) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing508(int result) {
  if (result >= 0 && result <= 4) {
    return "اداء ضعيف";
  } else if (result >= 5 && result <= 6) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing509(int result) {
  if (result >= 0 && result <= 1) {
    return "اداء متوسط";
  } else if (result >= 2 && result <= 3) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}

String evaluateing510(int result) {
  if (result >= 0 && result <= 6) {
    return "اداء ضعيف";
  } else if (result >= 7 && result <= 8) {
    return "اداء متوسط";
  } else {
    return "اداء جيد";
  }
}
