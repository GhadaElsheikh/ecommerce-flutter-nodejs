const { User } = require("../models/userModel");
const asyncWrapper = require("../middleware/asyncWrapperMiddleware");
const sendError = require("../utils/sendError");
const { Status } = require("../utils/httpStatus");
const { Token } = require("../models/tokenModel");

exports.getMe = asyncWrapper(async (req, res) => {
  const user = await User.findById(req.user.id);
  if (!user) {
    return sendError(res, Status.NOT_FOUND, "User not found");
  }
  res.json(user);
});

exports.updateMe = asyncWrapper(async (req, res) => {
  const { name, email } = req.body;
  const updates = {};
  if (name) updates.name = name;
  if (email) updates.email = email;

  if (!Object.keys(updates).length) {
    return sendError(res, Status.BAD_REQUEST, "Nothing to update");
  }

  if (updates.email) {
    const emailInUse = await User.findOne({
      email: updates.email,
      _id: { $ne: req.user.id },
    });
    if (emailInUse) {
      return sendError(res, Status.BAD_REQUEST, "Email already in use");
    }
  }

  const user = await User.findByIdAndUpdate(
    req.user.id,
    { $set: updates },
    { new: true, runValidators: true },
  );

  res.json(user);
});

exports.deleteMe = asyncWrapper(async (req, res) => {
  const user = await User.findByIdAndDelete(req.user.id);
  if (!user) {
    return sendError(res, Status.NOT_FOUND, "User not found");
  }
  await Token.deleteMany({ userId: req.user.id });
  res.json({ message: "Account deleted successfully" });
});

// for admins
exports.getUsers = asyncWrapper(async (req, res) => {
  const users = await User.find();
  res.json(users);
});

exports.getUser = asyncWrapper(async (req, res) => {
  const user = await User.findById(req.params.id);
  if (!user) {
    return sendError(res, Status.NOT_FOUND, "User not found");
  }
  res.json(user);
});

exports.deleteUser = asyncWrapper(async (req, res) => {
  if (req.params.id === req.user.id) {
    return sendError(
      res,
      Status.BAD_REQUEST,
      "Use /me endpoint to delete your own account",
    );
  }

  const user = await User.findByIdAndDelete(req.params.id);
  if (!user) {
    return sendError(res, Status.NOT_FOUND, "User not found");
  }

  await Token.deleteMany({ userId: req.params.id });
  res.json({ message: `User ${user.email} deleted successfully` });
});
