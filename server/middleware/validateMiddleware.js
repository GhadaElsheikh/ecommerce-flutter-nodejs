const { validationResult } = require("express-validator");
const sendError = require("../utils/sendError");
const { Status } = require("../utils/httpStatus");

const validate = (req, res, next) => {
  const errors = validationResult(req);

  if (!errors.isEmpty()) {
    const groupedErrors = errors.array().reduce((acc, err) => {
      if (!acc[err.path]) acc[err.path] = [];
      acc[err.path].push(err.msg);
      return acc;
    }, {});

    return sendError(res, Status.BAD_REQUEST, "Bad request", groupedErrors);
  }

  next();
};

module.exports = validate;
