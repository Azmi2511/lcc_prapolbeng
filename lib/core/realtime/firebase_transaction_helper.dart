import 'package:firebase_database/firebase_database.dart';

class FirebaseTransactionHelper {

  static Future<TransactionResult>
      runSafeTransaction({

    required DatabaseReference ref,

    required dynamic Function(dynamic)
        update,

  }) async {

    return await ref.runTransaction(

      (currentData) {

        try {

          return Transaction.success(
            update(currentData),
          );

        } catch (e) {

          return Transaction.abort();
        }
      },

      applyLocally: false,
    );
  }
}