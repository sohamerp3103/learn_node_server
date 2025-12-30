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
