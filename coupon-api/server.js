const express = require("express");
const cors = require("cors");

const app = express();

app.use(cors());
app.use(express.json());

const coupons = [
  { id: 1, title: "50% OFF Pizza", description: "Get 50% discount on all pizzas." },
  { id: 2, title: "Buy 1 Get 1 Free", description: "Applicable on selected items." },
  { id: 3, title: "Free Delivery", description: "No delivery charges above ₹199." },
  { id: 4, title: "20% Cashback", description: "Get cashback on UPI payment." },
  { id: 5, title: "Flat ₹100 OFF", description: "Valid on orders above ₹499." }
];

app.get("/api/coupons", (req, res) => {
  res.status(200).json({
    success: true,
    count: coupons.length,
    data: coupons
  });
});

const PORT = 5000;

app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
