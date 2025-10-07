const express = require('express');
const router  = express.Router();
const {
  getAllShelterCodes,
  getShelterCodeById,
  getShelterCodeByCode,
  addShelterCode,
  updateShelterCode,
  deleteShelterCode,
  searchShelterCodesByPrefix,
} = require('../models/shelterCode');

/* READ -------------------------------------------------- */
// GET /api/shelter-codes
router.get('/shelter-codes', (_req, res) =>
  getAllShelterCodes((err, rows) =>
    err ? res.status(500).json({ error: err.message }) : res.json(rows)
  )
);

// GET /api/shelter-codes/:id
router.get('/shelter-codes/:id', (req, res) =>
  getShelterCodeById(req.params.id, (err, row) =>
    err            ? res.status(500).json({ error: err.message })
    : !row         ? res.status(404).json({ message: 'Not found' })
                   : res.json(row)
  )
);

// GET /api/shelter-codes/code/:code
router.get('/shelter-codes/code/:code', (req, res) =>
  getShelterCodeByCode(req.params.code, (err, row) =>
    err            ? res.status(500).json({ error: err.message })
    : !row         ? res.status(404).json({ message: 'Not found' })
                   : res.json(row)
  )
);

// GET /api/shelter-codes/search/:prefix
router.get('/shelter-codes/search/:prefix', (req, res) =>
  searchShelterCodesByPrefix(req.params.prefix, (err, rows) =>
    err ? res.status(500).json({ error: err.message }) : res.json(rows)
  )
);

/* WRITE (optional) ------------------------------------- */
router.post('/shelter-codes', (req, res) => {
  const { code, latitude, longitude } = req.body;
  if (!code || latitude == null || longitude == null)
    return res.status(400).json({ message: 'code, latitude, longitude required' });

  addShelterCode(code, latitude, longitude, (err, id) =>
    err ? res.status(500).json({ error: err.message })
        : res.status(201).json({ id, code, latitude, longitude })
  );
});

router.put('/shelter-codes/:id', (req, res) => {
  const { code, latitude, longitude } = req.body;
  updateShelterCode(req.params.id, code, latitude, longitude, (err, ok) =>
    err  ? res.status(500).json({ error: err.message })
    : !ok? res.status(404).json({ message: 'Not found' })
         : res.json({ message: 'Updated' })
  );
});

router.delete('/shelter-codes/:id', (req, res) =>
  deleteShelterCode(req.params.id, (err, ok) =>
    err  ? res.status(500).json({ error: err.message })
    : !ok? res.status(404).json({ message: 'Not found' })
         : res.json({ message: 'Deleted' })
  )
);

module.exports = router;
