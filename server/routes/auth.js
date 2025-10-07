const express = require('express');
const bcrypt  = require('bcryptjs');
const jwt     = require('jsonwebtoken');
const db      = require('../db');

const authRouter = express.Router();

// POST /api/signup
authRouter.post('/signup', async (req, res) => {
  try {
    const { name, email, password } = req.body;

    db.query('SELECT * FROM users WHERE email_address = ?', [email],
      async (err, rows) => {
        if (err)  return res.status(500).json({ error: err.message });
        if (rows.length)
          return res.status(400).json({ message: 'Email already exists' });

        const hashed = await bcrypt.hash(password, 12);

        const insertSql = `
          INSERT INTO users
            (user_type_id, username, email_address, password, created_date)
          VALUES (2, ?, ?, ?, NOW())
        `;
        db.query(insertSql, [name, email, hashed], (err2) => {
          if (err2) return res.status(500).json({ error: err2.message });
          res.status(201).json({ message: 'User created' });
        });
      });
  } catch (e) {
    res.status(500).json({ error: e.message });
  }
});

// POST /api/signin
authRouter.post('/signin', (req, res) => {
  const { email, password } = req.body;

  db.query('SELECT * FROM users WHERE email_address = ?', [email],
    async (err, rows) => {
      if (err)  return res.status(500).json({ error: err.message });
      if (!rows.length)
        return res.status(400).json({ message: 'Invalid credentials' });

      const user = rows[0];
      const match = await bcrypt.compare(password, user.password);
      if (!match)
        return res.status(400).json({ message: 'Invalid credentials' });

      const token = jwt.sign({ id: user.id }, process.env.JWT_SECRET, {
        expiresIn: '7d',
      });
      res.json({ token, user: { id: user.id, name: user.username, email } });
    });
});

module.exports = authRouter;
