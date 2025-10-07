require('dotenv').config();
const express = require('express');
const cors    = require('cors');

const authRouter        = require('./routes/auth');
const shelterCodeRouter = require('./routes/shelterCodeRoutes');
const tasksRouter       = require('./routes/tasksRoutes');
const reportRouter      = require('./routes/reportRoutes');

const PORT = process.env.PORT || 3001;
const app  = express();

// ── middleware ───────────────────────────────────
app.use(express.json());
app.use(cors({ origin: '*', credentials: true }));

// ── mount routers under the common base path ─────
app.use('/api', authRouter);
app.use('/api', shelterCodeRouter);
app.use('/api', tasksRouter);
app.use('/api', reportRouter);

// ── test route ───────────────────────────────────
app.get('/api/test', (req, res) =>
  res.json({ message: 'Server is running!' })
);

app.listen(PORT, '0.0.0.0', () =>
  console.log(`Server running on port ${PORT}`)
);
