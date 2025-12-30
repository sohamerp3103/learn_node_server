const router = require("express").Router();
const auth = require("../middlewares/auth.middleware");
const controller = require("../controllers/user.controller");

router.get("/", auth, controller.getUsers);
router.get("/:id", controller.getUserById);
router.post("/", controller.createUser);

module.exports = router;
