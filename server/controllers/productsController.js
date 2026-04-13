const Product = require("../models/productModel");
const asyncWrapper = require("../middleware/asyncWrapperMiddleware");
const sendError = require("../utils/sendError");
const { Status } = require("../utils/httpStatus");

exports.getAllProducts = asyncWrapper(async (req, res) => {
  const filter = {};
  if (req.query.category) filter.category = req.query.category;
  if (req.query.search) {
    filter.$or = [
      { name: { $regex: req.query.search, $options: "i" } },
      { description: { $regex: req.query.search, $options: "i" } },
    ];
  }
  const products = await Product.find(filter).populate("category", "name");
  res.json(products);
});

exports.getProduct = asyncWrapper(async (req, res) => {
  const product = await Product.findById(req.params.id).populate(
    "category",
    "name",
  );
  if (!product) {
    return sendError(res, Status.NOT_FOUND, "Product not found");
  }
  res.json(product);
});

exports.createProduct = asyncWrapper(async (req, res) => {
  const { name, description, price, stock, category, image } = req.body;
  const product = await Product.create({
    name,
    description,
    price,
    stock,
    category,
    image,
  });
  res.status(Status.CREATED).json(product);
});

exports.updateProduct = asyncWrapper(async (req, res) => {
  const { name, description, price, stock, category, image, isActive } =
    req.body;

  const updates = {};
  if (name) updates.name = name;
  if (description) updates.description = description;
  if (price !== undefined) updates.price = price;
  if (stock !== undefined) updates.stock = stock;
  if (category) updates.category = category;
  if (image) updates.image = image;
  if (isActive !== undefined) updates.isActive = isActive;

  if (!Object.keys(updates).length) {
    return sendError(res, Status.BAD_REQUEST, "Nothing to update");
  }

  const product = await Product.findByIdAndUpdate(
    req.params.id,
    { $set: updates },
    { new: true, runValidators: true },
  ).populate("category", "name");

  if (!product) {
    return sendError(res, Status.NOT_FOUND, "Product not found");
  }

  res.json(product);
});

exports.deleteProduct = asyncWrapper(async (req, res) => {
  const product = await Product.findByIdAndDelete(req.params.id);
  if (!product) {
    return sendError(res, Status.NOT_FOUND, "Product not found");
  }
  res.json({ message: "Product deleted successfully" });
});
