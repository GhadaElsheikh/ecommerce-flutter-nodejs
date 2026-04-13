const express = require("express");
const router = express.Router();
const productsController = require("../controllers/productsController");
const authenticateToken = require("../middleware/authenticateTokenMiddleware");
const adminOnly = require("../middleware/adminMiddleware");

router.get("/", productsController.getAllProducts);
router.get("/:id", productsController.getProduct);

router.use(authenticateToken, adminOnly);
router.post("/", productsController.createProduct);
router.put("/:id", productsController.updateProduct);
router.delete("/:id", productsController.deleteProduct);

module.exports = router;
