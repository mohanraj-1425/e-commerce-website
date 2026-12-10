# ShopEasy – E-Commerce MVP

Full-stack e-commerce app: **HTML/CSS/vanilla JS** frontend, **Node.js + Express** REST API, **SQLite** database (better-sqlite3), JWT auth with bcrypt-hashed passwords.

## Setup
```bash
npm install
cp .env.example .env      # then set JWT_SECRET to a long random string
npm run seed              # creates shopeasy.db, 3 categories, 15 products, admin user
npm start                 # http://localhost:3000
```

**Admin login:** `admin@shopeasy.com` / `Admin@123` (change after first login in a real deployment)
Customers register from the Register page.

## Features (scope document coverage)
- Auth: register, login, logout, JWT, role-based access (guest / customer / admin), profile update API
- Catalogue: search, category filter, sort by price, pagination (8/page), product detail, out-of-stock blocking
- Cart: add, change quantity (capped at stock), remove, live navbar badge
- Checkout: validated shipping form, COD only, order + items + stock + cart clear in **one DB transaction**
- Orders: history, detail/confirmation, cancel while *Placed* (stock restored)
- Admin: dashboard stats, product CRUD (soft delete), category CRUD, all orders, status Placed → Shipped → Delivered, low-stock highlight (< 5)

## Folder structure
```
server/  app.js db.js schema.sql seed.sql seed.js
         middleware/ (auth.js, validate.js)   routes/ (auth, products, cart, orders, admin)
public/  index.html product.html login.html register.html cart.html checkout.html
         success.html orders.html  admin/ (dashboard, products, orders)  css/  js/common.js
```

## API
| Method | Endpoint | Access |
|---|---|---|
| POST | /api/auth/register, /api/auth/login | Public |
| GET / PUT | /api/auth/me | Logged in |
| GET | /api/products?search=&category=&page=&sort=(newest\|price_asc\|price_desc) | Public |
| GET | /api/products/:id | Public |
| POST / PUT / DELETE | /api/products(/:id) | Admin |
| GET | /api/categories | Public |
| POST / PUT / DELETE | /api/categories(/:id) | Admin |
| GET / POST | /api/cart | Customer |
| PUT / DELETE | /api/cart/:itemId | Customer |
| POST / GET | /api/orders | Customer |
| GET | /api/orders/:id | Owner / Admin |
| PUT | /api/orders/:id/cancel | Customer |
| GET | /api/admin/orders, /api/admin/stats, /api/admin/products | Admin |
| PATCH | /api/admin/orders/:id/status  `{ "status": "Shipped" }` | Admin |

All responses are JSON. Errors use `{ "error": "message" }` with status 400/401/403/404/500.

## Notes
- Prices are stored as integer **paise** (₹1 = 100) to avoid rounding errors.
- Security: parameterized SQL everywhere, `esc()` on all user text rendered in the DOM, roles checked on the server.
- Still to do yourself (deliverables): ER diagram, Postman collection, screenshots, Git commits.
