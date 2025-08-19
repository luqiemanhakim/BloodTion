const functions = require("firebase-functions");
const admin = require("firebase-admin");
// To avoid deployment errors, do not call admin.initializeApp() in your code

exports.sendDonationCountdownReminders = functions.pubsub
  .schedule("every day 09:00")
  .timeZone("Asia/Kuala_Lumpur")
  .onRun(async (context) => {
    const db = admin.firestore();
    const logsRef = db.collection("donationLog");
    const usersRef = db.collection("users");
    const now = new Date();

    const donorMap = new Map();

    const snapshot = await logsRef.orderBy("donationDate", "desc").get();

    snapshot.forEach((doc) => {
      const data = doc.data();
      const donorId = data.donorId;
      if (!donorMap.has(donorId)) {
        donorMap.set(donorId, data);
      }
    });

    for (const [donorId, donation] of donorMap.entries()) {
      const donationDate = donation.donationDate.toDate
        ? donation.donationDate.toDate()
        : donation.donationDate;
      const diffInDays = Math.floor(
        (now - donationDate) / (1000 * 60 * 60 * 24),
      );

      let messageText = "";
      if (diffInDays === 26) {
        messageText = "You have 1 month left before you can donate again.";
      } else if (diffInDays === 49) {
        messageText = "You can donate again in 1 week!";
      } else if (diffInDays === 55) {
        messageText = "You can donate again tomorrow!";
      }

      if (messageText) {
        // Get user's FCM token
        const userSnapshot = await usersRef.doc(donorId).get();
        const user = userSnapshot.data();
        const fcmToken = user?.fcmToken;
        if (!fcmToken) continue;

        const message = {
          token: fcmToken,
          notification: {
            title: "Donation Reminder",
            body: messageText,
          },
        };

        try {
          await admin.messaging().send(message);
          console.log(`Sent reminder to ${donorId}: ${messageText}`);
        } catch (error) {
          console.error("Failed to send notification:", error);
        }
      }
    }

    return null;
  });
