require("dotenv/config");
const helmet = require("helmet");
const cors = require("cors");
const compression = require("compression");
const morgan = require("morgan");
const express = require("express");
const rateLimit = require("express-rate-limit");
const connectDB = require("./config/db");
const errorHandler = require("./middleware/errorHandlerMiddleware");

const app = express();
const env = process.env;
const apiUrl = env.API_URL;

app.use(helmet());
app.use(cors());
app.use(compression());
app.use(express.json());
app.use(morgan("tiny"));

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000,
  max: 100,
  message: "Too many requests from this IP, try again later.",
});

app.use(limiter);

app.use(`${apiUrl}/auth`, require("./routes/authRoutes"));
app.use(`${apiUrl}/users`, require("./routes/usersRoutes"));
app.use(`${apiUrl}/categories`, require("./routes/categoriesRoutes"));
app.use(`${apiUrl}/products`, require("./routes/productsRoutes"));
app.use(`${apiUrl}/orders`, require("./routes/ordersRoutes"));
app.use(`${apiUrl}/cart`, require("./routes/cartRoutes"));
app.use(`${apiUrl}/wishlist`, require("./routes/wishlistRoutes"));

app.use(errorHandler);
const hostname = env.HOSTNAME;
const port = env.PORT;

connectDB().then(async () => {
  app.listen(port, hostname, () => {
    console.log(`Server running at http://${hostname}:${port}`);
  });
});
