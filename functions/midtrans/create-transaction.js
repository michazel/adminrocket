import { onRequest } from "firebase-functions/v2/https";
import midtransClient from "midtrans-client";
import corsLib from "cors";
const cors = corsLib({ origin: true });

const { 
  MIDTRANS_SERVER_KEY, 
  MIDTRANS_CLIENT_KEY 
} = keycloakConfig;

export const createMidtransTransaction = onRequest({
    region: "asia-southeast2",
    cpu: 1,
    memory: "512MiB",   // bisa diganti misal 1GiB, 2GiB
    maxInstances: 3,    // tetap bisa dipakai
  }, (req, res) => {
  cors(req, res, async () => {
    if (req.method !== "POST") {
      return res.status(405).send("Method Not Allowed");
    }

    // Buat Snap API client
    let snap = new midtransClient.Snap({
      isProduction: false, // Ubah ke true kalau sudah live
      serverKey: MIDTRANS_SERVER_KEY,
      clientKey: MIDTRANS_CLIENT_KEY 
    });

    const { order_id, gross_amount, customer_details, item_details } = req.body;

    let parameter = {
      transaction_details: {
        order_id,
        gross_amount
      },
      customer_details,
      item_details,
    };

    try {
      let transaction = await snap.createTransaction(parameter);
      res.json({
        token: transaction.token,
        redirect_url: transaction.redirect_url
      });
    } catch (err) {
      console.error(err);
      res.status(500).send("Gagal untuk memuat transaksi");
    }
  });
});
