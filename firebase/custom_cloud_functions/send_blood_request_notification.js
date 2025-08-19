const functions = require("firebase-functions");
const admin = require("firebase-admin");
// Do not call admin.initializeApp() here

exports.sendBloodRequestNotification = functions.firestore
  .document("bloodRequest/{requestId}")
  .onCreate(async (snap, context) => {
    const bloodRequest = snap.data();

    try {
      // Get all users that have fcm_tokens subcollection
      const usersRef = admin.firestore().collection("users");
      const usersSnapshot = await usersRef.get();

      const successfulNotifications = [];
      const failedNotifications = [];

      for (const userDoc of usersSnapshot.docs) {
        const userId = userDoc.id;
        const userData = userDoc.data();

        // Get FCM tokens for this user
        const tokensSnapshot = await userDoc.ref.collection("fcm_tokens").get();

        if (!tokensSnapshot.empty) {
          // Get the first valid token
          const tokenDoc = tokensSnapshot.docs[0];
          const tokenData = tokenDoc.data();

          if (tokenData.fcm_token) {
            const message = {
              token: tokenData.fcm_token,
              notification: {
                title: "🚨 Urgent Blood Request",
                body: `${bloodRequest.bloodType} blood needed at ${bloodRequest.location}`,
              },
              android: {
                priority: "high",
                notification: {
                  channelId: "blood_requests",
                  priority: "max",
                  sound: "default",
                },
              },
              data: {
                type: "blood_request",
                click_action: "FLUTTER_NOTIFICATION_CLICK",
                screen: "UrgentBloodRequest",
                requestId: context.params.requestId,
              },
            };

            try {
              // Send notification
              await admin.messaging().send(message);
              console.log(
                `Successfully sent blood request notification to user ${userId}`,
              );
              successfulNotifications.push(userId);

              // Store notification in userNotifications
              await admin.firestore().collection("userNotifications").add({
                userId: userId,
                title: message.notification.title,
                body: message.notification.body,
                timestamp: admin.firestore.FieldValue.serverTimestamp(),
                read: false,
                type: "blood_request",
                requestId: context.params.requestId,
              });
            } catch (error) {
              console.error(`Error sending to user ${userId}:`, error);
              failedNotifications.push(userId);

              if (
                error.code === "messaging/invalid-registration-token" ||
                error.code === "messaging/registration-token-not-registered"
              ) {
                await tokenDoc.ref.delete();
                console.log(`Deleted invalid token for user ${userId}`);
              }
            }
          }
        }
      }

      console.log(
        `Successfully sent blood request notifications to ${successfulNotifications.length} users`,
      );
      if (failedNotifications.length > 0) {
        console.log(
          `Failed to send notifications to ${failedNotifications.length} users`,
        );
      }

      return {
        success: true,
        successCount: successfulNotifications.length,
        failureCount: failedNotifications.length,
      };
    } catch (error) {
      console.error("Error in sendBloodRequestNotification:", error);
      console.error("Error details:", error.message);
      return { error: error.message };
    }
  });
