const { Schema, model } = require("mongoose");
const productSchema = new Schema(
  {
    name: { type: String, required: true, trim: true },
    description: { type: String, default: "" },
    price: { type: Number, required: true, min: 0 },
    stock: { type: Number, default: 0, min: 0 },
    category: {
      type: Schema.Types.ObjectId,
      ref: "Category",
      required: true,
    },
    image: {
      type: String,
      default: null,
    },
    isActive: { type: Boolean, default: true },
  },
  { timestamps: true },
);
module.exports = model("Product", productSchema);
