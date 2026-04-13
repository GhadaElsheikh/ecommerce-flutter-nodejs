const { Status } = require("../utils/httpStatus");
const sendError = require("../utils/sendError");

const adminOnly = (req, res, next) => {
  if (req.user && req.user.isAdmin === true) {
    return next();
  }

  return sendError(res, Status.FORBIDDEN, "Access denied, admins only");
};

module.exports = adminOnly;
