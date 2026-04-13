const express = require("express");
const router = express.Router();
const usersController = require("../controllers/usersController");
const authenticateToken = require("../middleware/authenticateTokenMiddleware");
const adminOnly = require("../middleware/adminMiddleware");

router.use(authenticateToken);
router.get("/me", usersController.getMe);
router.put("/me", usersController.updateMe);
router.delete("/me", usersController.deleteMe);

router.use(adminOnly);
router.get("/", usersController.getUsers);
router.get("/:id", usersController.getUser);
router.delete("/:id", usersController.deleteUser);

module.exports = router;
