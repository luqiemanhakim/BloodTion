const functions = require("firebase-functions");
const admin = require("firebase-admin");
// Do not call admin.initializeApp() in FlutterFlow

exports.sendDonationCountdown = functions.pubsub
  .schedule("every 5 minutes") // temporary schedule for testing
  .timeZone("Asia/Kuala_Lumpur")
  .onRun(async (context) => {
    const db = admin.firestore();
    const donationRef = db.collection("donationLog");

    const snapshot = await donationRef.get();
    const now = new Date();

    for (const doc of snapshot.docs) {
      const donation = doc.data();
      const donorId = donation.donorId;
      const donationDate =
        donation.donationDate?.toDate?.() || donation.donationDate;

      if (!donorId || !donationDate) {
        console.log(`Skipping doc ${doc.id}: missing donorId or donationDate`);
        continue;
      }

      // Calculate days left to donate again (56 days cooldown)
      const nextEligibleDate = new Date(donationDate);
      nextEligibleDate.setDate(nextEligibleDate.getDate() + 56);

      const timeDiff = nextEligibleDate - now;
      const daysLeft = Math.ceil(timeDiff / (1000 * 60 * 60 * 24));

      if (daysLeft > 0) {
        // Get donor's FCM token from users collection
        const usersRef = db.collection("users");
        const userSnapshot = await usersRef
          .where("idNum", "==", donorId)
          .limit(1)
          .get();

        if (userSnapshot.empty) {
          console.log(`No user found for donorId ${donorId}`);
          continue;
        }

        const user = userSnapshot.docs[0].data();
        const fcmToken = user.fcmToken;

        if (!fcmToken) {
          console.log(`Missing FCM token for user ${donorId}`);
          continue;
        }

        const message = {
          token: fcmToken,
          notification: {
            title: "Donation Countdown",
            body: `You have ${daysLeft} days left before you can donate again.`,
          },
        };

        try {
          await admin.messaging().send(message);
          console.log(`Sent countdown to ${donorId}: ${daysLeft} days left`);
        } catch (error) {
          console.error("Failed to send message:", error);
        }
      } else {
        console.log(`User ${donorId} is already eligible or overdue`);
      }
    }

    return null;
  });
