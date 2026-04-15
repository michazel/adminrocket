import { onSchedule } from "firebase-functions/v2/scheduler";
import admin from "../firebase.js";

export const cleanPendingAppointments = onSchedule({
    region: "asia-southeast2", // sama seperti webhook
    cpu: 1,
    memory: "512MiB",          // bisa ubah ke "1GiB" kalau datanya besar
    maxInstances: 3,
    schedule: "0 0 * * *", // atau pakai cron string seperti "0 0 * * *"
    timeZone: "Asia/Jakarta",   // biar sesuai zona waktu Indonesia
  }, async () => {
  const firestore = admin.firestore();
  
  // Status yang mau dihapus
  const unwantedStatuses = ["pending", "expire", "cancel", "deny"];
  const cutoff = new Date(Date.now() - 24 * 60 * 60 * 1000);

  // Loop semua status yang mau dibersihkan
  for (const status of unwantedStatuses) {
    const snapshot = await firestore
      .collection("appointments")
      .where("statusPayment", "==", status)
      .where("createdAt", "<", cutoff) // lebih dari 24 jam
      .get();

    if (snapshot.empty) continue;

    const batch = firestore.batch();
    snapshot.forEach(doc => batch.delete(doc.ref));
    await batch.commit();
  }
});
