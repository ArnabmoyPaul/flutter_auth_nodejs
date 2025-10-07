const express = require('express');
const {
  getAllMajorTasks,
  getSubTasksByMajorId,
  getAllMajorWithSubs,
} = require('../models/tasks');

const router = express.Router();

// GET /api/tasks          → [{ id, title, subTasks: [...] }]
router.get('/tasks', (req, res) =>
  getAllMajorWithSubs((err, data) =>
    err ? res.status(500).json({ error: err.message }) : res.json(data)
  )
);

// GET /api/tasks/major    → [{ id, title }]
router.get('/tasks/major', (req, res) =>
  getAllMajorTasks((err, tasks) =>
    err ? res.status(500).json({ error: err.message }) : res.json(tasks)
  )
);

// GET /api/tasks/:id/sub  → [{ id, title }]
router.get('/tasks/:id/sub', (req, res) =>
  getSubTasksByMajorId(req.params.id, (err, subs) =>
    err ? res.status(500).json({ error: err.message }) : res.json(subs)
  )
);

module.exports = router;
