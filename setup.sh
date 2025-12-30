#!/bin/bash

echo "🚀 Generating CodeWiki Best Node.js Project..."

# Create folders
mkdir -p src/{routes,controllers,services,middlewares,models,utils}

# Initialize npm
npm init -y

# Install dependencies
npm install express cors jsonwebtoken

# ---------------- server.js ----------------
cat <<EOF > src/server.js
const app = require("./app");

const PORT = 3000;

app.listen(PORT, () => {
  console.log(\`🚀 Server running on http://localhost:\${PORT}\`);
});
EOF

# ---------------- app.js ----------------
cat <<EOF > src/app.js
const express = require("express");
const cors = require("cors");

const userRoutes = require("./routes/user.routes");
const authRoutes = require("./routes/auth.routes");
const errorMiddleware = require("./middlewares/error.middleware");

const app = express();

app.use(cors());
app.use(express.json());

app.get("/", (req, res) => {
  res.json({ status: "OK", service: "CodeWiki Test API" });
});

app.use("/api/auth", authRoutes);
app.use("/api/users", userRoutes);

app.use(errorMiddleware);

module.exports = app;
EOF

# ---------------- auth.routes.js ----------------
cat <<EOF > src/routes/auth.routes.js
const router = require("express").Router();
const { login } = require("../controllers/auth.controller");

router.post("/login", login);

module.exports = router;
EOF

# ---------------- user.routes.js ----------------
cat <<EOF > src/routes/user.routes.js
const router = require("express").Router();
const auth = require("../middlewares/auth.middleware");
const controller = require("../controllers/user.controller");

router.get("/", auth, controller.getUsers);
router.get("/:id", controller.getUserById);
router.post("/", controller.createUser);

module.exports = router;
EOF

# ---------------- auth.controller.js ----------------
cat <<EOF > src/controllers/auth.controller.js
const jwt = require("jsonwebtoken");

exports.login = (req, res) => {
  const { email, password } = req.body;

  if (email !== "admin@test.com" || password !== "123456") {
    return res.status(401).json({ message: "Invalid credentials" });
  }

  const token = jwt.sign(
    { id: 1, role: "ADMIN" },
    "SECRET_KEY",
    { expiresIn: "1h" }
  );

  res.json({ message: "Login successful", token });
};
EOF

# ---------------- user.controller.js ----------------
cat <<EOF > src/controllers/user.controller.js
const userService = require("../services/user.service");

exports.getUsers = (req, res) => {
  res.json(userService.getAll());
};

exports.getUserById = (req, res) => {
  res.json(userService.getById(req.params.id));
};

exports.createUser = (req, res) => {
  res.status(201).json(userService.create(req.body));
};
EOF

# ---------------- user.service.js ----------------
cat <<EOF > src/services/user.service.js
let users = [{ id: 1, name: "Admin", email: "admin@test.com" }];

exports.getAll = () => users;

exports.getById = (id) => users.find(u => u.id == id);

exports.create = (data) => {
  const user = { id: Date.now(), ...data };
  users.push(user);
  return user;
};
EOF

# ---------------- auth.middleware.js ----------------
cat <<EOF > src/middlewares/auth.middleware.js
const jwt = require("jsonwebtoken");

module.exports = (req, res, next) => {
  const token = req.headers.authorization?.split(" ")[1];

  if (!token) {
    return res.status(401).json({ message: "Token missing" });
  }

  try {
    req.user = jwt.verify(token, "SECRET_KEY");
    next();
  } catch {
    res.status(403).json({ message: "Invalid token" });
  }
};
EOF

# ---------------- error.middleware.js ----------------
cat <<EOF > src/middlewares/error.middleware.js
module.exports = (err, req, res, next) => {
  console.error(err);
  res.status(500).json({ message: "Internal Server Error" });
};
EOF

echo "✅ CodeWiki Node.js project generated successfully!"
echo "👉 Run: node src/server.js"
