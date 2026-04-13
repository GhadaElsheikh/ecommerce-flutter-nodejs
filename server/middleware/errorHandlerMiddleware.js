const { Status } = require("../utils/httpStatus");
const sendError = require("../utils/sendError");

const errorHandler = (err, req, res, next) => {
  console.error(err.stack);

  if (err instanceof SyntaxError && err.status === 400 && "body" in err) {
    return sendError(res, Status.BAD_REQUEST, "Malformed JSON");
  }

  return sendError(res, Status.SERVER_ERROR, "Internal server error");
};

module.exports = errorHandler;
