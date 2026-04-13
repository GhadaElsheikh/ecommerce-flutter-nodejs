const { Schema, model } = require("mongoose");

const categorySchema = new Schema(
  {
    name: { type: String, required: true, trim: true, unique: true },
    description: { type: String, default: "" },
    image: {
      type: String,
      default: null,
    },
  },
  { timestamps: true },
);

module.exports = model("Category", categorySchema);


