// routes/otp.js
import express from "express";
import { sendOtp } from "../services/twilioService.js";

const router = express.Router();

// Temporary OTP store
let otpStore = {};

// --------------------
// Send OTP
// --------------------
router.post("/send-otp", async (req, res) => {
  try {
    const { phone } = req.body;
    if (!phone) return res.status(400).json({ success: false, message: "Phone is required" });

    const otp = Math.floor(100000 + Math.random() * 900000).toString();
    otpStore[phone] = otp;

    await sendOtp(phone, otp);

    res.json({ success: true, message: "OTP sent successfully" });
  } catch (err) {
    console.error(err);
    res.status(500).json({ success: false, message: "Failed to send OTP" });
  }
});

// --------------------
// Verify OTP
// --------------------
router.post("/verify-otp", (req, res) => {
  const { phone, otp } = req.body;
  if (!phone || !otp) return res.status(400).json({ success: false, message: "Phone and OTP required" });

  if (otpStore[phone] && otpStore[phone] === otp) {
    delete otpStore[phone];
    return res.json({ success: true, message: "OTP verified!" });
  }

  res.status(400).json({ success: false, message: "Invalid OTP" });
});

export default router;

