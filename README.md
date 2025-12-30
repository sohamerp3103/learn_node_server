# 🚀 CodeWiki Node.js API Starter

A clean and minimal **Node.js + Express** project structure generated using a shell script.  
Perfect for learning, testing, and bootstrapping RESTful APIs with authentication and clean architecture.

---

## 📦 Tech Stack

- Node.js
- Express.js
- JWT (jsonwebtoken)
- CORS
- REST API architecture

---

## 📂 Project Structure

src/
├── app.js
├── server.js
├── routes/
│   ├── auth.routes.js
│   └── user.routes.js
├── controllers/
│   ├── auth.controller.js
│   └── user.controller.js
├── services/
│   └── user.service.js
├── middlewares/
│   ├── auth.middleware.js
│   └── error.middleware.js
├── models/
├── utils/

⚙️ Installation & Setup
1️⃣ Generate the Project
bash generate.sh

2️⃣ Install Dependencies

(Automatically handled by the script)

npm install

3️⃣ Run the Server
node src/server.js


Server will start at:

http://localhost:3000

🔍 API Endpoints
✅ Health Check

GET /

Response:

{
  "status": "OK",
  "service": "CodeWiki Test API"
}

🔐 Authentication
Login

POST /api/auth/login

Request Body:

{
  "email": "admin@test.com",
  "password": "123456"
}


Response:

{
  "message": "Login successful",
  "token": "JWT_TOKEN"
}

👤 Users API
Get All Users (Protected)

GET /api/users

Headers:

Authorization: Bearer <JWT_TOKEN>

Get User by ID

GET /api/users/:id

Create User

POST /api/users

Request Body:

{
  "name": "John Doe",
  "email": "john@test.com"
}

🛡 Authentication Middleware

Uses JWT for protected routes

Token must be provided in request headers:

Authorization: Bearer <token>

🧠 Notes

Uses in-memory storage (no database)

JWT secret is hardcoded (SECRET_KEY)

Replace secrets with environment variables for production

Ideal for:

Learning Node.js architecture

API prototyping

Demo & interview projects

🚀 Future Enhancements

Environment variables (dotenv)

Database integration (MongoDB / PostgreSQL)

Input validation (Joi / Zod)

Role-based authorization

Unit & integration tests

Docker support