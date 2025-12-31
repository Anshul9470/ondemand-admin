// services/twilioService.js
import twilio from "twilio";
import dotenv from "dotenv";
dotenv.config();

const client = twilio(process.env.TWILIO_SID, process.env.TWILIO_AUTH);

export const sendOtp = async (phone, otp) => {
  return client.messages.create({
    body: `Your OTP is: ${otp}`,
    from: process.env.TWILIO_PHONE,
    to: phone,
  });
};
