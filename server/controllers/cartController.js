const Order = require("../models/orderModel");
const Product = require("../models/productModel");
const asyncWrapper = require("../middleware/asyncWrapperMiddleware");
const sendError = require("../utils/sendError");
const { Status } = require("../utils/httpStatus");

const recalculateTotal = (products) =>
  products.reduce(
    (total, item) => total + item.product.price * item.quantity,
    0,
  );

exports.getCart = asyncWrapper(async (req, res) => {
  const cart = await Order.findOne({
    user: req.user.id,
    status: "pending",
  }).populate("products.product", "name image price");

  if (!cart) return res.json({ products: [], totalPrice: 0 });

  res.json(cart);
});

exports.addItem = asyncWrapper(async (req, res) => {
  const { productId, quantity = 1 } = req.body;

  const product = await Product.findById(productId);
  if (!product) return sendError(res, Status.NOT_FOUND, "Product not found");
  if (product.stock < quantity)
    return sendError(res, Status.BAD_REQUEST, "Insufficient stock");

  let cart = await Order.findOne({ user: req.user.id, status: "pending" });
  if (!cart) {
    cart = await Order.create({
      user: req.user.id,
      products: [],
      totalPrice: 0,
      status: "pending",
    });
  }

  const existingItem = cart.products.find((item) =>
    item.product.equals(productId),
  );
  if (existingItem) {
    existingItem.quantity += quantity;
  } else {
    cart.products.push({ product: productId, quantity });
  }
  await cart.populate("products.product", "name image price");
  cart.totalPrice = recalculateTotal(cart.products);
  await cart.save();
  res.json(cart);
});

exports.updateItem = asyncWrapper(async (req, res) => {
  const { quantity } = req.body;
  if (!quantity || quantity < 1)
    return sendError(res, Status.BAD_REQUEST, "Quantity must be at least 1");

  const cart = await Order.findOne({
    user: req.user.id,
    status: "pending",
  }).populate("products.product", "name image price");
  if (!cart) return sendError(res, Status.NOT_FOUND, "Cart not found");

  const item = cart.products.id(req.params.itemId);
  if (!item) return sendError(res, Status.NOT_FOUND, "Item not found in cart");

  if (item.product.stock < quantity)
    return sendError(res, Status.BAD_REQUEST, "Insufficient stock");

  item.quantity = quantity;
  cart.totalPrice = recalculateTotal(cart.products);
  await cart.save();

  res.json(cart);
});
exports.removeItem = asyncWrapper(async (req, res) => {
  const cart = await Order.findOne({
    user: req.user.id,
    status: "pending",
  }).populate("products.product", "name image price");
  if (!cart) return sendError(res, Status.NOT_FOUND, "Cart not found");

  const item = cart.products.id(req.params.itemId);
  if (!item) return sendError(res, Status.NOT_FOUND, "Item not found in cart");

  item.deleteOne();
  cart.totalPrice = recalculateTotal(cart.products);
  await cart.save();

  res.json(cart);
});

exports.clearCart = asyncWrapper(async (req, res) => {
  const cart = await Order.findOne({ user: req.user.id, status: "pending" });
  if (!cart) return res.json({ message: "Cart is already empty" });

  cart.products = [];
  cart.totalPrice = 0;
  await cart.save();

  res.json({ message: "Cart cleared" });
});
