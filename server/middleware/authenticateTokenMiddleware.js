const { Status } = require("../utils/httpStatus");
const jwt = require("jsonwebtoken");
const sendError = require("../utils/sendError");

const authenticateToken = (req, res, next) => {
  const authHeader = req.headers.authorization;

  if (!authHeader) {
    return sendError(res, Status.UNAUTHORIZED, "Authorization header missing");
  }

  const parts = authHeader.split(" ");
  if (parts.length !== 2 || parts[0] !== "Bearer") {
    return sendError(
      res,
      Status.UNAUTHORIZED,
      "Invalid authorization format. Use: Bearer <token>",
    );
  }

  const accessToken = parts[1];

  jwt.verify(accessToken, process.env.ACCESS_TOKEN_SECRET, (err, decoded) => {
    if (err) {
      if (err.name === "TokenExpiredError") {
        return sendError(res, Status.UNAUTHORIZED, "Access token expired");
      }
      return sendError(res, Status.UNAUTHORIZED, "Invalid access token");
    }

    req.user = { id: decoded.id, isAdmin: decoded.isAdmin };
    next();
  });
};

module.exports = authenticateToken;
