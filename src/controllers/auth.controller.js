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
