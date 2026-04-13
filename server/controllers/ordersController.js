const Order = require("../models/orderModel");
const Product = require("../models/productModel");
const asyncWrapper = require("../middleware/asyncWrapperMiddleware");
const sendError = require("../utils/sendError");
const { Status } = require("../utils/httpStatus");

exports.createOrder = asyncWrapper(async (req, res) => {
  const cart = await Order.findOne({
    user: req.user.id,
    status: "pending",
  }).populate("products.product");

  if (!cart || cart.products.length === 0) {
    return sendError(res, Status.BAD_REQUEST, "Your cart is empty");
  }

  for (const item of cart.products) {
    if (item.product.stock < item.quantity) {
      return sendError(
        res,
        Status.BAD_REQUEST,
        `Insufficient stock for "${item.product.name}"`,
      );
    }
  }

  for (const item of cart.products) {
    await Product.findByIdAndUpdate(item.product._id, {
      $inc: { stock: -item.quantity },
    });
  }

  cart.status = "confirmed";
  await cart.save();

  res.status(Status.CREATED).json(cart);
});

exports.getOrder = asyncWrapper(async (req, res) => {
  const order = await Order.findOne({
    _id: req.params.id,
    user: req.user.id,
  }).populate("products.product", "name image price");

  if (!order) {
    return sendError(res, Status.NOT_FOUND, "Order not found");
  }

  res.json(order);
}); 

exports.getMyOrders = asyncWrapper(async (req, res) => {
  const orders = await Order.find({ user: req.user.id })
    .populate("products.product", "name image price")
    .sort({ createdAt: -1 });

  res.json(orders);
});

exports.getAllOrders = asyncWrapper(async (req, res) => {
  const orders = await Order.find({})
    .populate("user", "name email")
    .populate("products.product", "name image price")
    .sort({ createdAt: -1 });

  res.json(orders);
});

exports.updateOrder = asyncWrapper(async (req, res) => {
  const { status } = req.body;

  const allowed = ["confirmed", "shipped", "delivered", "canceled"];
  if (!allowed.includes(status)) {
    return sendError(
      res,
      Status.BAD_REQUEST,
      `Invalid status. Allowed: ${allowed.join(", ")}`,
    );
  }

  const order = await Order.findByIdAndUpdate(
    req.params.id,
    { $set: { status } },
    { new: true },
  );

  if (!order) {
    return sendError(res, Status.NOT_FOUND, "Order not found");
  }

  res.json(order);
});

exports.deleteOrder = asyncWrapper(async (req, res) => {
  const order = await Order.findByIdAndDelete(req.params.id);

  if (!order) {
    return sendError(res, Status.NOT_FOUND, "Order not found");
  }

  res.json({ message: "Order deleted successfully" });
});
