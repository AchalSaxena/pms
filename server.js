require('dotenv').config();
const express = require('express');
const cors = require('cors');
const path = require('path');

const app = express();
app.use(cors());
app.use(express.json());

// Serve all static files (HTML, CSS, JS) from PMS root
app.use(express.static(path.join(__dirname)));

// Root → serve index.html directly
app.get('/', (_req, res) => {
  res.sendFile(path.join(__dirname, 'index.html'));
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`✅ PVAP running at http://localhost:${PORT}`);
});
