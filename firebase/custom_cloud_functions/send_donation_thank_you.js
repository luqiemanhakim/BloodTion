const functions = require("firebase-functions");
const admin = require("firebase-admin");
// Do not call admin.initializeApp() here

exports.sendDonationThankYou = functions.firestore
  .document("donationLog/{docId}")
  .onCreate(async (snap, context) => {
    const newDonation = snap.data();
    const donorId = newDonation.donorId;

    if (!donorId) {
      console.log("No donorId found in donationLog.");
      return null;
    }

    try {
      // Search for the donor in users collection using idNum
      const usersRef = admin.firestore().collection("users");
      const querySnapshot = await usersRef
        .where("idNum", "==", donorId)
        .limit(1)
        .get();

      if (querySnapshot.empty) {
        console.log(`No user found for donorId: ${donorId}`);
        return null;
      }

      const userDoc = querySnapshot.docs[0];
      const userId = userDoc.id;
      const userData = userDoc.data();
      const displayName = userData.display_name || userData.nickName || "Donor";

      // Get FCM tokens from the user's fcm_tokens subcollection
      const tokensSnapshot = await admin
        .firestore()
        .collection("users")
        .doc(userId)
        .collection("fcm_tokens")
        .get();

      if (tokensSnapshot.empty) {
        console.log(`No FCM tokens found for userId: ${userId}`);
        return null;
      }

      // Collect all valid tokens and send notifications one by one
      const successfulTokens = [];
      const failedTokens = [];

      for (const tokenDoc of tokensSnapshot.docs) {
        const tokenData = tokenDoc.data();
        if (!tokenData.fcm_token) continue;

        const message = {
          token: tokenData.fcm_token, // Single token
          notification: {
            title: "Thank You for Donating ❤️",
            body: `Thank you for your blood donation today, ${displayName}!`,
          },
          android: {
            priority: "high",
            notification: {
              channelId: "donation_notifications",
            },
          },
          data: {
            type: "thank_you",
            click_action: "FLUTTER_NOTIFICATION_CLICK",
            screen: "trackerPage",
          },
        };

        try {
          // Send to individual token
          const response = await admin.messaging().send(message);
          console.log("Successfully sent message:", response);
          successfulTokens.push(tokenData.fcm_token);

          // Update the user's fcmToken field with the successful token
          await admin.firestore().collection("users").doc(userId).update({
            fcmToken: tokenData.fcm_token,
          });
        } catch (error) {
          console.error(
            "Error sending message to token:",
            tokenData.fcm_token,
            error,
          );
          failedTokens.push(tokenData.fcm_token);
        }
      }

      console.log(`Successfully sent to ${successfulTokens.length} tokens`);
      if (failedTokens.length > 0) {
        console.log(`Failed to send to ${failedTokens.length} tokens`);
      }

      // Store notification in userNotifications
      await admin
        .firestore()
        .collection("userNotifications")
        .add({
          userId: userId,
          title: "Thank You for Donating ❤️",
          body: `Thank you for your blood donation today, ${displayName}!`,
          timestamp: admin.firestore.FieldValue.serverTimestamp(),
          read: false,
          type: "thank_you",
          donationId: context.params.docId,
        });

      console.log(`Notification stored for user ${displayName}`);
      return { success: true };
    } catch (error) {
      console.error("Error in sendDonationThankYou:", error);
      console.error("Error details:", error.message);
      return { error: error.message };
    }
  });
