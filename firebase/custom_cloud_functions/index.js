const admin = require("firebase-admin/app");
admin.initializeApp();

const sendDonationThankYou = require("./send_donation_thank_you.js");
exports.sendDonationThankYou = sendDonationThankYou.sendDonationThankYou;
const sendDonationCountdown = require("./send_donation_countdown.js");
exports.sendDonationCountdown = sendDonationCountdown.sendDonationCountdown;
const sendDonationCountdownReminders = require("./send_donation_countdown_reminders.js");
exports.sendDonationCountdownReminders =
  sendDonationCountdownReminders.sendDonationCountdownReminders;
const sendDonationEligibilityReminders = require("./send_donation_eligibility_reminders.js");
exports.sendDonationEligibilityReminders =
  sendDonationEligibilityReminders.sendDonationEligibilityReminders;
const sendBloodRequestNotification = require("./send_blood_request_notification.js");
exports.sendBloodRequestNotification =
  sendBloodRequestNotification.sendBloodRequestNotification;
