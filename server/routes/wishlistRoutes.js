const express = require("express");
const router = express.Router();
const wishlistController = require("../controllers/wishlistController");

const authenticateToken = require("../middleware/authenticateTokenMiddleware");

router.use(authenticateToken);

router.get("/", wishlistController.getWishlist);
router.post("/:productId", wishlistController.addToWishlist);
router.delete("/:productId", wishlistController.removeFromWishlist);

module.exports = router;
