const { User } = require("../models/userModel");
const { Token } = require("../models/tokenModel");
const { Status } = require("../utils/httpStatus");
const bcrypt = require("bcrypt");
const { generateTokensForUser } = require("../utils/tokenService");
const jwt = require("jsonwebtoken");
const asyncWrapper = require("../middleware/asyncWrapperMiddleware");
const sendError = require("../utils/sendError");

exports.register = asyncWrapper(async (req, res) => {
  const { name, email, password } = req.body;

  const existingUser = await User.findOne({ email });
  if (existingUser) {
    return sendError(res, Status.BAD_REQUEST, "User already exists");
  }

  const user = new User({
    name,
    email,
    passwordHash: await bcrypt.hash(password, 10),
  });
  await user.save();

  const tokens = await generateTokensForUser(user);

  res.status(Status.CREATED).json({
    user,
    accessToken: tokens.accessToken,
    refreshToken: tokens.refreshToken,
  });
});

exports.login = asyncWrapper(async (req, res) => {
  const { email, password } = req.body;
  const user = await User.findOne({ email }).select("+passwordHash");
  if (!user) {
    return sendError(res, Status.UNAUTHORIZED, "Invalid email or password");
  }

  const isMatch = await bcrypt.compare(password, user.passwordHash);

  if (!isMatch) {
    return sendError(res, Status.UNAUTHORIZED, "Invalid email or password");
  }

  const tokens = await generateTokensForUser(user);

  res.json({
    user,
    accessToken: tokens.accessToken,
    refreshToken: tokens.refreshToken,
  });
});

exports.refreshToken = asyncWrapper(async (req, res) => {
  const { refreshToken } = req.body;

  if (!refreshToken) {
    return sendError(res, Status.UNAUTHORIZED, "Refresh token required");
  }

  let decoded;
  try {
    decoded = jwt.verify(refreshToken, process.env.REFRESH_TOKEN_SECRET);
  } catch {
    return sendError(res, Status.FORBIDDEN, "Invalid or expired refresh token");
  }

  const storedToken = await Token.findOne({ userId: decoded.id, refreshToken });
  if (!storedToken) {
    return sendError(res, Status.FORBIDDEN, "Invalid refresh token");
  }

  const user = await User.findById(decoded.id);
  if (!user) {
    return sendError(res, Status.NOT_FOUND, "User not found");
  }

  const tokens = await generateTokensForUser(user);

  res.json({
    accessToken: tokens.accessToken,
    refreshToken: tokens.refreshToken,
  });
});

exports.logout = asyncWrapper(async (req, res) => {
  const { refreshToken } = req.body;

  if (!refreshToken) {
    return sendError(res, Status.BAD_REQUEST, "Refresh token required");
  }

  await Token.findOneAndDelete({ userId: req.user.id, refreshToken });

  res.json({ message: "Logged out successfully" });
});
