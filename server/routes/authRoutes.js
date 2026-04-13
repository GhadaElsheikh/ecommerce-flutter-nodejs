const express = require("express");
const router = express.Router();
const authController = require("../controllers/authController");
const authValidators = require("../validators/authValidators");
const validate = require("../middleware/validateMiddleware");
const authenticateToken = require("../middleware/authenticateTokenMiddleware");

router.post(
  "/register",
  authValidators.registerValidator,
  validate,
  authController.register,
);
router.post(
  "/login",
  authValidators.loginValidator,
  validate,
  authController.login,
);
router.post("/refresh-token", authController.refreshToken);

router.post("/logout", authenticateToken, authController.logout);

module.exports = router;
