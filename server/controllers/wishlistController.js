const { User } = require("../models/userModel");
const Product = require("../models/productModel");
const asyncWrapper = require("../middleware/asyncWrapperMiddleware");
const sendError = require("../utils/sendError");
const { Status } = require("../utils/httpStatus");

exports.getWishlist = asyncWrapper(async (req, res) => {
  const user = await User.findById(req.user.id).populate({
    path: "wishlist.productId",
    model: "Product",
  });

  if (!user) {
    return sendError(res, Status.NOT_FOUND, "User not found");
  }

  const products = user.wishlist.map((item) => item.productId).filter(Boolean);

  res.json({
    products,
  });
});

exports.addToWishlist = asyncWrapper(async (req, res) => {
  const { productId } = req.params;

  const product = await Product.findById(productId);
  if (!product) {
    return sendError(res, Status.NOT_FOUND, "Product not found");
  }

  const user = await User.findById(req.user.id);

  const alreadyAdded = user.wishlist.some(
    (item) => item.productId.toString() === productId,
  );

  if (alreadyAdded) {
    return sendError(res, Status.BAD_REQUEST, "Product already in wishlist");
  }

  user.wishlist.push({ productId });
  await user.save();

  res.json(null);
});

exports.removeFromWishlist = asyncWrapper(async (req, res) => {
  const { productId } = req.params;

  const user = await User.findById(req.user.id);
  if (!user) {
    return sendError(res, Status.NOT_FOUND, "User not found");
  }

  user.wishlist = user.wishlist.filter(
    (item) => item.productId.toString() !== productId,
  );

  await user.save();

  res.json(null);
});
