const Category = require("../models/categoryModel");
const asyncWrapper = require("../middleware/asyncWrapperMiddleware");
const sendError = require("../utils/sendError");
const { Status } = require("../utils/httpStatus");

exports.getAllCategories = asyncWrapper(async (req, res) => {
  const categories = await Category.find();
  res.json(categories);
});

exports.getCategoryById = asyncWrapper(async (req, res) => {
  const category = await Category.findById(req.params.id);

  if (!category) {
    return sendError(res, Status.NOT_FOUND, "Category not found");
  }

  res.json(category);
});

exports.createCategory = asyncWrapper(async (req, res) => {
  const { name, description, image } = req.body;

  const existing = await Category.findOne({ name });
  if (existing) {
    return sendError(res, Status.BAD_REQUEST, "Category already exists");
  }

  const category = await Category.create({ name, description, image });
  res.status(Status.CREATED).json(category);
});

exports.updateCategory = asyncWrapper(async (req, res) => {
  const { name, description, image } = req.body;

  const updates = {};
  if (name) updates.name = name;
  if (description) updates.description = description;
  if (image) updates.image = image;

  if (!Object.keys(updates).length) {
    return sendError(res, Status.BAD_REQUEST, "Nothing to update");
  }

  if (updates.name) {
    const existing = await Category.findOne({
      name: updates.name,
      _id: { $ne: req.params.id },
    });
    if (existing) {
      return sendError(res, Status.BAD_REQUEST, "Category name already in use");
    }
  }

  const category = await Category.findByIdAndUpdate(
    req.params.id,
    { $set: updates },
    { new: true, runValidators: true },
  );

  if (!category) {
    return sendError(res, Status.NOT_FOUND, "Category not found");
  }

  res.json(category);
});

exports.deleteCategory = asyncWrapper(async (req, res) => {
  const category = await Category.findByIdAndDelete(req.params.id);

  if (!category) {
    return sendError(res, Status.NOT_FOUND, "Category not found");
  }

  res.json({ message: "Category deleted successfully" });
});
