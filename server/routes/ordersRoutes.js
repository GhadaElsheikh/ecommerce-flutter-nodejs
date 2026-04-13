const express = require("express");
const router = express.Router();
const ordersController = require("../controllers/ordersController");
const authenticateToken = require("../middleware/authenticateTokenMiddleware");
const adminOnly = require("../middleware/adminMiddleware");

router.use(authenticateToken);
router.post("/", ordersController.createOrder);
router.get("/", ordersController.getMyOrders);
router.get("/:id", ordersController.getOrder);

router.use(adminOnly);
router.get("/admin/all", ordersController.getAllOrders);
router.put("/:id", ordersController.updateOrder);
router.delete("/:id", ordersController.deleteOrder);

module.exports = router;
