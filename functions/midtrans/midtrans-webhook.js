import { onRequest } from "firebase-functions/v2/https";
import admin from "../firebase.js";
import corsLib from "cors";
const cors = corsLib({ origin: true });

export const midtransWebhook = onRequest({ 
  region: "asia-southeast2",
  cpu: 1,
  memory: "512MiB",   // bisa diganti misal 1GiB, 2GiB
  maxInstances: 3,
  }, (req, res) => {
  cors(req, res, async () => {
    try {
      const notification = req.body;
      const firestore = admin.firestore();
      console.log("Webhook data:", notification);


      const orderId = notification.order_id;
      const transactionStatus = notification.transaction_status; // pending, settlement, deny, cancel, expire
      const paymentName =
        notification.acquirer ||
        notification.issuer ||
        (notification.va_numbers && notification.va_numbers[0]?.bank) ||
        notification.payment_type ||
        "unknown";

      // Update Firestore appointment status
      await firestore.collection("appointments").doc(orderId).update({
        statusAppt: 'Dalam Process',
        statusPayment: transactionStatus,
        datePayment: admin.firestore.FieldValue.serverTimestamp(),
        paymentName: paymentName
      });

      res.status(200).send("OK");
    } catch (err) {
      console.error(err);
      res.status(500).send("Error");
    }
  });
});
