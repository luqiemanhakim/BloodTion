const functions = require("firebase-functions");
const admin = require("firebase-admin");

exports.sendDonationEligibilityReminders = functions.pubsub
  .schedule("every 5 minutes") // Slightly later than countdown, or same time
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
        donorMap.set(donorId, data); // Only latest donation per donor
      }
    });

    for (const [donorId, donation] of donorMap.entries()) {
      const donationDate = donation.donationDate.toDate
        ? donation.donationDate.toDate()
        : donation.donationDate;
      const diffInDays = Math.floor(
        (now - donationDate) / (1000 * 60 * 60 * 24),
      );

      if (diffInDays >= 56) {
        const userSnapshot = await usersRef.doc(donorId).get();
        const user = userSnapshot.data();
        const fcmToken = user?.fcmToken;
        if (!fcmToken) continue;

        const message = {
          token: fcmToken,
          notification: {
            title: "You're eligible to donate again!",
            body: "Consider saving lives today — you can donate again now.",
          },
        };

        try {
          await admin.messaging().send(message);
          console.log(`Eligibility reminder sent to ${donorId}`);
        } catch (error) {
          console.error(
            `Failed to send eligibility notification to ${donorId}:`,
            error,
          );
        }
      }
    }

    return null;
  });
