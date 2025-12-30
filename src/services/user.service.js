let users = [{ id: 1, name: "Admin", email: "admin@test.com" }];

exports.getAll = () => users;

exports.getById = (id) => users.find(u => u.id == id);

exports.create = (data) => {
  const user = { id: Date.now(), ...data };
  users.push(user);
  return user;
};
