const jwt = require("jsonwebtoken");
const Token = require("../models/tokenModel");

async function generateTokensForUser(user) {
  await Token.deleteMany({ userId: user._id });

  const accessToken = jwt.sign(
    { id: user._id, isAdmin: user.isAdmin },
    process.env.ACCESS_TOKEN_SECRET,
    { expiresIn: "1h" },
  );

  const refreshToken = jwt.sign(
    { id: user._id },
    process.env.REFRESH_TOKEN_SECRET,
    { expiresIn: "60d" },
  );

  await new Token({ userId: user._id, refreshToken }).save();

  return { accessToken, refreshToken };
}

module.exports = { generateTokensForUser };
