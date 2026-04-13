const express = require("express");
const router = express.Router();
const cartController = require("../controllers/cartController");
const authenticateToken = require("../middleware/authenticateTokenMiddleware");

router.use(authenticateToken);
router.get("/", cartController.getCart);
router.post("/", cartController.addItem);
router.put("/:itemId", cartController.updateItem);
router.delete("/:itemId", cartController.removeItem);
router.delete("/", cartController.clearCart);

module.exports = router;
